Tarefa: gerar no ChatGPT as fotos dos produtos do site "Bontà Italiane" e colocá-las no site.

1. Pegue o código: repositório GitHub `hashyirama/comosehace`, branch `claude/zen-wright-x90ymz`, pasta `bonta-italiane/`.
   (Se ainda não tiver: `git clone -b claude/zen-wright-x90ymz https://github.com/hashyirama/comosehace.git`)
2. Abra `bonta-italiane/fotos/PROMPTS.md`. Ele tem 13 lotes (lote-01 a lote-13), cada um com um prompt pronto.
3. No navegador, no ChatGPT, cole o prompt de cada lote, um por vez, sempre na mesma conversa para manter o estilo. Baixe a imagem gerada e salve como `bonta-italiane/fotos/cuadriculas/lote-NN.png` (lote-01.png, lote-02.png…).
   - Confira se a grade é 4x4, tem fundo creme, está sem texto e com os produtos na ordem da lista. Se não, gere de novo só aquele lote.
   - Se o limite de imagens de uma conta do ChatGPT acabar, troque para a outra conta (o usuário tem duas) e continue do lote seguinte.
4. Rode `pip install pillow` e depois `python3 bonta-italiane/fotos/cortar.py`. As fotos saem em `bonta-italiane/img/produtos/<produto>.jpg`, na ordem de `fotos/lotes.json`.
   Para refazer só alguns lotes: `python3 bonta-italiane/fotos/cortar.py 4 9`.
5. Abra `bonta-italiane/index.html` no navegador e confira os cartões. Se uma foto estiver trocada, regenere o lote e corte de novo.
6. Opcional: gere também a foto do topo (`img/hero.jpg`) e as 13 fotos de categoria (`img/categorias/*.jpg`) com os prompts de `bonta-italiane/FOTOS.md`.
7. Faça commit das imagens (as grades e `img/`) e dê push na mesma branch `claude/zen-wright-x90ymz`.
