#!/usr/bin/env python3
"""Corta as grades 4x4 geradas no ChatGPT em fotos individuais de produto.

Uso:  python3 bonta-italiane/fotos/cortar.py            (todos os lotes encontrados)
      python3 bonta-italiane/fotos/cortar.py 3 7        (só os lotes 3 e 7)

Lê fotos/cuadriculas/lote-NN.png (ou .jpg/.webp), segue a ordem de fotos/lotes.json
e grava img/produtos/<produto>.jpg (400x400, JPG). Precisa do Pillow: pip install pillow
"""
import json, sys
from pathlib import Path
from PIL import Image

AQUI = Path(__file__).resolve().parent
GRADES = AQUI / "cuadriculas"
SAIDA = AQUI.parent / "img" / "produtos"
LADO = 400      # tamanho final de cada foto
MARGEM = 0.03   # corta 3% de cada borda da célula para evitar restos da célula vizinha

lotes = json.loads((AQUI / "lotes.json").read_text(encoding="utf-8"))
pedidos = {int(a) for a in sys.argv[1:]} or set(range(1, len(lotes) + 1))
SAIDA.mkdir(parents=True, exist_ok=True)

feitos = 0
for n in sorted(pedidos):
    arq = next((GRADES / f"lote-{n:02d}{ext}" for ext in (".png", ".jpg", ".jpeg", ".webp")
                if (GRADES / f"lote-{n:02d}{ext}").exists()), None)
    if not arq:
        print(f"lote {n:02d}: imagem não encontrada, pulando")
        continue
    img = Image.open(arq).convert("RGB")
    W, H = img.size
    cw, ch = W / 4, H / 4
    for i, nome in enumerate(lotes[n - 1]):
        lin, col = divmod(i, 4)
        mx, my = cw * MARGEM, ch * MARGEM
        caixa = (round(col * cw + mx), round(lin * ch + my), round((col + 1) * cw - mx), round((lin + 1) * ch - my))
        img.crop(caixa).resize((LADO, LADO), Image.LANCZOS).save(SAIDA / f"{nome}.jpg", quality=88, optimize=True)
        feitos += 1
    print(f"lote {n:02d}: {len(lotes[n - 1])} fotos")
print(f"Pronto: {feitos} fotos em {SAIDA}")
