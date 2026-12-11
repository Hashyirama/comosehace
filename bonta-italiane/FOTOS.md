# Fotos do site Bontà Italiane

O site já funciona sem fotos (mostra etiquetas coloridas no lugar). Assim que você colocar as imagens nas pastas abaixo, com os nomes exatos, elas aparecem sozinhas. Não precisa mexer no código.

```
bonta-italiane/
  img/hero.jpg                 → foto grande do topo (horizontal, 1600×1100 px)
  img/categorias/<nome>.jpg    → 13 fotos, uma por categoria (vertical 4:5, 1000×1250 px)
  img/produtos/<nome>.jpg      → opcional, uma por produto (4:3, 800×600 px)
```

Ordem de prioridade: se um produto não tiver foto própria, o site usa a foto da categoria. Então **comece pelas 13 fotos de categoria + o hero**: com isso o site já fica completo.

## Como evitar cara de IA

Cole este bloco no começo da conversa com o ChatGPT e depois peça cada foto:

> Vou te pedir fotos para o site de uma distribuidora de produtos italianos. Regras para TODAS as fotos: aparência de foto real tirada por um fotógrafo de comida com câmera full-frame e lente 50 mm, luz natural de janela vinda da esquerda, sombras suaves e reais, leve granulação de filme, cores naturais e um pouco quentes (nada saturado, nada brilhante demais). Superfícies reais e com uso: bancada de madeira gasta, mármore com manchas, papel manteiga amassado, pano de linho. Pequenas imperfeições: migalhas, farinha espalhada, um respingo de azeite. Composição simples e um pouco assimétrica, como num livro de receitas. NÃO usar: bandeira da Itália, fundo desfocado genérico, vapor exagerado, brilho plástico, simetria perfeita, texto, logotipos ou embalagens de marcas.

Dicas: peça sempre **"sem texto e sem logotipos"**; se a imagem sair “perfeita demais”, responda *“mais natural, como foto de celular de um bom restaurante, menos produzida”*. Corte/redimensione para o tamanho indicado antes de salvar como `.jpg`.

## Prompts

**img/hero.jpg** (horizontal 3:2)
> Balcão de uma salumeria italiana de bairro visto de frente, fim de tarde. Em primeiro plano, sobre uma tábua de madeira gasta: uma mozzarella de búfala rasgada mostrando o interior, uma burrata, fatias finas de prosciutto e um pedaço de parmigiano com faca de queijo. Ao fundo, fora de foco, prateleiras com latas de tomate e garrafas de vinho, e salames pendurados. Espaço vazio no canto inferior direito.

**img/categorias/pasta-secca.jpg** (vertical 4:5)
> Vários formatos de massa seca crua (rigatoni, espaguete, paccheri, penne) espalhados sobre papel pardo e mármore, um pouco de semolina, vistos de cima em ângulo de 45°. Sem embalagens.

**img/categorias/pasta-fresca.jpg**
> Massa fresca feita à mão sobre tábua de madeira enfarinhada: orecchiette, cavatelli e um ninho de tagliatelle, uma faca de massa ao lado, mãos de uma senhora entrando na borda do quadro.

**img/categorias/latticini.jpg**
> Mozzarella de búfala e burrata em uma tigela de cerâmica rústica com um pouco do soro, uma burrata aberta escorrendo stracciatella, folhas de manjericão.

**img/categorias/farina.jpg**
> Saco de papel de farinha sem marca aberto, concha de metal com farinha, uma bola de massa de pizza descansando, bancada de madeira coberta de farinha. Luz lateral forte mostrando a textura.

**img/categorias/salumi.jpg**
> Tábua de frios italianos: prosciutto fatiado muito fino, salame, mortadela com pistache, capocollo, guanciale inteiro. Papel manteiga amassado embaixo, faca de fatiar ao lado.

**img/categorias/formaggi.jpg**
> Roda de parmigiano aberta com a faca em forma de amêndoa cravada, pedaços de pecorino, provolone pendurado ao fundo, lascas de queijo na madeira.

**img/categorias/salse.jpg**
> Tomates pelati inteiros despejados de uma lata sem rótulo numa panela de ferro, tomates San Marzano frescos ao lado, manjericão, colher de pau manchada de molho.

**img/categorias/conserve.jpg**
> Potes de vidro abertos com azeitonas taggiasche, alcachofras no azeite, tomates secos e alcaparras no sal; garrafa de azeite extravirgem sem rótulo; pão rústico.

**img/categorias/dolci.jpg**
> Bandeja de doces napolitanos: cannoli pequenos com ricota e pistache, uma fatia de pastiera, sfogliatelle; açúcar de confeiteiro caindo levemente; papel de confeitaria.

**img/categorias/pasticceria.jpg**
> Laboratório de confeitaria: tigela grande com creme de pistache verde-oliva (cor natural, não neon), granella de pistache, conchas de cannoli vazias e tartellette vazias numa assadeira.

**img/categorias/pizza.jpg**
> Pizza napolitana recém-saída do forno a lenha, borda alta com manchas de queimado (leopardatura), sobre uma pá de madeira; caixas de pizza de papelão kraft sem estampa empilhadas ao fundo.

**img/categorias/vini.jpg**
> Duas garrafas de vinho sem rótulo (um branco, um tinto) e taças meio cheias numa mesa de trattoria com toalha de linho, luz de fim de tarde.

**img/categorias/bevande.jpg**
> Garrafas de cerveja geladas sem rótulo com gotas de condensação num balde de gelo de metal, mesa de bar de madeira; ao lado copos de chá gelado de pêssego.

## Fotos de produto (opcional)

Para produtos de marca (De Cecco, Rummo, Mutti, Kinder, Caputo…) **não gere com IA**: o ChatGPT inventa embalagens erradas e isso passa a impressão de site falso. O melhor é tirar foto com o celular do produto real no estoque: fundo liso claro (papel ou parede branca), perto de uma janela, sem flash, celular paralelo ao produto. Para itens sem marca (mozzarella, frios a granel, doces), você pode usar o mesmo estilo de prompt das categorias.

Salve cada foto em `img/produtos/` com o nome exato da lista:

### Pasta seca

- `bucatini-n-15-de-cecco-500-gr.jpg` — Bucatini n.15 – De Cecco (/ 500 gr)
- `ditalini-lisci-n-58-de-cecco-500-gr.jpg` — Ditalini Lisci n.58 – De Cecco (/ 500 gr)
- `linguine-n-13-rummo-500-gr.jpg` — Linguine n.13 – Rummo (/ 500 gr)
- `linguine-n-7-de-cecco-500-gr.jpg` — Linguine n.7 – De Cecco (/ 500 gr)
- `pasta-mista-n-120-de-cecco-500-gr.jpg` — Pasta Mista n.120 – De Cecco (/ 500 gr)
- `penne-rigate-n-41-500-gr.jpg` — Penne Rigate n.41 (/ 500 gr)
- `penne-ziti-rigate-n-27-de-cecco-500-gr.jpg` — Penne Ziti Rigate n.27 – De Cecco (/ 500 gr)
- `riso-carnaroli-scotti-kg.jpg` — Riso Carnaroli – Scotti (/ kg)
- `spaghetti-grossi-quadrati-n-221-rummo-500-gr.jpg` — Spaghetti Grossi Quadrati n.221 – Rummo (/ 500 gr)
- `spaghettoni-n-220-de-cecco-500-gr.jpg` — Spaghettoni n.220 – De Cecco (/ 500 gr)
- `spaghetti-n-3-rummo-500-gr.jpg` — Spaghetti n.3 – Rummo (/ 500 gr)
- `fettuccine-n-223-de-cecco-500-gr.jpg` — Fettuccine n.223 – De Cecco (/ 500 gr)
- `rigatoni-n-24-de-cecco-500-gr.jpg` — Rigatoni n.24 – De Cecco (/ 500 gr)
- `rigatoni-n-50-rummo-500-gr.jpg` — Rigatoni n.50 – Rummo (/ 500 gr)
- `rigatoni-n-50-divella-500-gr.jpg` — Rigatoni n.50 – Divella (/ 500 gr)
- `spaghetti-divella-500-gr.jpg` — Spaghetti – Divella (/ 500 gr)
- `penne-divella-500-gr.jpg` — Penne – Divella (/ 500 gr)
- `spaghetti-de-cecco-500-gr.jpg` — Spaghetti – De Cecco (/ 500 gr)
- `lasagna-all-uovo-de-cecco-500-gr.jpg` — Lasagna all'uovo – De Cecco (/ 500 gr)
- `penne-rigate-molisana-500-gr.jpg` — Penne Rigate – Molisana (/ 500 gr)

### Pasta fresca

- `spaghetti-alla-chitarra-nonna-viola-500-gr.jpg` — Spaghetti alla Chitarra – Nonna Viola (/ 500 gr)
- `fusilli-avellinesi-nonna-viola-500-gr.jpg` — Fusilli Avellinesi – Nonna Viola (/ 500 gr)
- `ravioli-ricotta-di-bufala-casa-buratti-500-gr.jpg` — Ravioli Ricotta di Bufala – Casa Buratti (/ 500 gr)
- `gnocchi-napoletani-tradizione-mediterranea-kg.jpg` — Gnocchi Napoletani – Tradizione Mediterranea (/ kg)
- `orecchiette-nonna-viola-500-gr.jpg` — Orecchiette – Nonna Viola (/ 500 gr)
- `scialatielli-nonna-viola-500-gr.jpg` — Scialatielli – Nonna Viola (/ 500 gr)
- `cavatelli-nonna-viola-500-gr.jpg` — Cavatelli – Nonna Viola (/ 500 gr)
- `tagliatelle-all-uovo-500-gr.jpg` — Tagliatelle all'uovo (/ 500 gr)
- `paccheri-nonna-viola-500-gr.jpg` — Paccheri – Nonna Viola (/ 500 gr)

### Lácteos frescos

- `mozzarella-di-bufala-250-gr-kg.jpg` — Mozzarella di Bufala (250 gr) (/ kg)
- `burratina-con-testa-125-gr-kg.jpg` — Burratina con Testa (125 gr) (/ kg)
- `mozzarella-cubettata-kg.jpg` — Mozzarella Cubettata (/ kg)
- `fiordilatte-in-acqua-kg.jpg` — Fiordilatte in Acqua (/ kg)
- `bocconcini-di-bufala-250-gr-kg.jpg` — Bocconcini di Bufala (250 gr) (/ kg)
- `fiordilatte-julienne-taglio-napoli-kg.jpg` — Fiordilatte Julienne Taglio Napoli (/ kg)
- `stracciatella-kg.jpg` — Stracciatella (/ kg)
- `provola-silana-bianca-affumicata-2-kg.jpg` — Provola Silana bianca/affumicata (/ 2 kg)
- `caciocavallo-fresco-kg.jpg` — Caciocavallo Fresco (/ kg)
- `stracchino-nonno-nanni-kg.jpg` — Stracchino – Nonno Nanni (/ kg)
- `gorgonzola-kg.jpg` — Gorgonzola (/ kg)
- `ricotta-fresca-1-5-kg.jpg` — Ricotta Fresca (/ 1,5 kg)
- `mascarpone-500-gr.jpg` — Mascarpone (/ 500 gr)
- `mascarpone-2-kg.jpg` — Mascarpone (/ 2 kg)
- `filoni-di-mozzarella-2-kg.jpg` — Filoni di Mozzarella (/ 2 kg)
- `burrata-affumicata-kg.jpg` — Burrata Affumicata (/ kg)
- `burrata-al-tartufo-125-gr-x.jpg` — Burrata al Tartufo (125 gr) (Precio a consultar)

### Harinas

- `farina-caputo-blu-25-kg.jpg` — Farina Caputo Blu (/ 25 kg)
- `farina-caputo-rossa-25-kg.jpg` — Farina Caputo Rossa (/ 25 kg)
- `farina-di-semola-rimacinata-5-kg.jpg` — Farina di Semola Rimacinata (/ 5 kg)
- `farina-di-semola-rimacinata-25-kg.jpg` — Farina di Semola Rimacinata (/ 25 kg)
- `farina-o-sole-napule-25-kg.jpg` — Farina – 'O Sole Napule (/ 25 kg)
- `farina-caputo-nuvola-25-kg.jpg` — Farina Caputo Nuvola (/ 25 kg)
- `farina-5st-pizza-napoletana-25-kg.jpg` — Farina 5ST Pizza Napoletana (/ 25 kg)

### Embutidos

- `prosciutto-crudo-a-pezzi-kg.jpg` — Prosciutto Crudo a Pezzi (/ kg)
- `prosciutto-crudo-intero-kg.jpg` — Prosciutto Crudo Intero (/ kg)
- `crudo-di-parma-kg.jpg` — Crudo di Parma (/ kg)
- `san-daniele-kg.jpg` — San Daniele (/ kg)
- `porchetta-tipo-ariccia-kg.jpg` — Porchetta tipo Ariccia (/ kg)
- `prosciutto-cotto-kg.jpg` — Prosciutto Cotto (/ kg)
- `salame-piccante-kg.jpg` — Salame Piccante (/ kg)
- `guanciale-kg.jpg` — Guanciale (/ kg)
- `bresaola-sottofesa-kg.jpg` — Bresaola Sottofesa (/ kg)
- `pancetta-arrotolata-kg.jpg` — Pancetta Arrotolata (/ kg)
- `pancetta-tesa-kg.jpg` — Pancetta Tesa (/ kg)
- `spianata-calabra-kg.jpg` — Spianata Calabra (/ kg)
- `salame-napoli-kg.jpg` — Salame Napoli (/ kg)
- `salame-milano-kg.jpg` — Salame Milano (/ kg)
- `speck-tirolo-kg.jpg` — Speck Tirolo (/ kg)
- `nduja-calabrese-kg.jpg` — 'Nduja Calabrese (/ kg)
- `bresaola-punta-d-anca-kg.jpg` — Bresaola Punta d'Anca (/ kg)
- `mortadella-fiorucci-kg.jpg` — Mortadella – Fiorucci (/ kg)
- `finocchiona-kg.jpg` — Finocchiona (/ kg)
- `capocollo-kg.jpg` — Capocollo (/ kg)

### Quesos

- `pecorino-grattugiato-busta-500-gr.jpg` — Pecorino Grattugiato (busta) (/ 500 gr)
- `mix-grattugiato-kg.jpg` — Mix Grattugiato (/ kg)
- `grana-a-pezzi-kg.jpg` — Grana a Pezzi (/ kg)
- `grana-grattugiato-kg.jpg` — Grana Grattugiato (/ kg)
- `parmigiano-a-pezzi-24-mesi-kg.jpg` — Parmigiano a Pezzi 24 Mesi (/ kg)
- `parmigiano-grattugiato-kg.jpg` — Parmigiano Grattugiato (/ kg)
- `caciocavallo-stagionato-kg.jpg` — Caciocavallo Stagionato (/ kg)
- `provolone-dolce-kg.jpg` — Provolone Dolce (/ kg)
- `provolone-piccante-kg.jpg` — Provolone Piccante (/ kg)
- `ricotta-stagionata-cacioricotta-kg.jpg` — Ricotta Stagionata – Cacioricotta (/ kg)
- `scamorza-affumicata-500-gr-500-gr.jpg` — Scamorza Affumicata (500 gr) (/ 500 gr)
- `formaggio-di-pecora-nigro-kg.jpg` — Formaggio di Pecora – Nigro (/ kg)
- `formaggio-farcito-con-olive-nigro-kg.jpg` — Formaggio Farcito con Olive – Nigro (/ kg)
- `formaggio-farcito-con-rucola-nigro-kg.jpg` — Formaggio Farcito con Rucola – Nigro (/ kg)
- `formaggio-farcito-con-peperoncino-nigro-kg.jpg` — Formaggio Farcito con Peperoncino – Nigro (/ kg)
- `provolone-asiago-kg.jpg` — Provolone Asiago (/ kg)
- `pecorino-a-pezzi-200-gr.jpg` — Pecorino a Pezzi (/ 200 gr)
- `pecorino-romano-forma-kg.jpg` — Pecorino Romano Forma (/ kg)
- `taleggio-kg.jpg` — Taleggio (/ kg)

### Salsas y tomate

- `pelati-nobile-strianese-la-rosina-3-kg.jpg` — Pelati Nobile – Strianese - La Rosina (/ 3 kg)
- `pelati-nobile-strianese-la-rosina-6-latte-6-3-kg.jpg` — Pelati Nobile (6 latte) – Strianese - La Rosina (/ 6 × 3 kg)
- `pa-pizza-la-fiammante-5-kg.jpg` — Pa' Pizza – La Fiammante (/ 5 kg)
- `polpa-fine-bon-sole-5-kg.jpg` — Polpa Fine – Bon Sole (/ 5 kg)
- `polpa-finissima-fiammante-5-kg.jpg` — Polpa Finissima – Fiammante (/ 5 kg)
- `polpa-mutti-700-gr.jpg` — Polpa – Mutti (/ 700 gr)
- `pelati-la-carmela-3-kg.jpg` — Pelati – La Carmela (/ 3 kg)
- `pesto-genovese-gaia-kg.jpg` — Pesto Genovese – Gaia (/ kg)
- `crema-4-formaggi-780-gr.jpg` — Crema 4 Formaggi (/ 780 gr)
- `crema-funghi-trifolati-780-gr.jpg` — Crema Funghi Trifolati (/ 780 gr)

### Conservas y aceite

- `friarielli-kg.jpg` — Friarielli (/ kg)
- `friarielli-3-kg.jpg` — Friarielli (/ 3 kg)
- `gamberi-all-olio-kg.jpg` — Gamberi all'olio (/ kg)
- `carciofi-all-acqua-box-2450-gr.jpg` — Carciofi all'acqua (box) (/ 2450 gr)
- `funghi-in-acqua-box-2550-gr.jpg` — Funghi in Acqua (box) (/ 2550 gr)
- `olio-extra-vergine-d-oliva-italiano-lt.jpg` — Olio Extra Vergine d'Oliva Italiano (/ lt)
- `olio-al-tartufo-bianco-250-ml.jpg` — Olio al Tartufo Bianco (/ 250 ml)
- `carciofi-marinati-980-gr.jpg` — Carciofi Marinati (/ 980 gr)
- `carciofi-grigliati-kg.jpg` — Carciofi Grigliati (/ kg)
- `olive-rondelle-nere-verdi-2-kg.jpg` — Olive Rondelle Nere/Verdi (/ 2 kg)
- `olive-rondelle-nere-verdi-5-kg.jpg` — Olive Rondelle Nere/Verdi (/ 5 kg)
- `olive-nere-al-vetro-la-bella-cerignola-3-kg.jpg` — Olive Nere al Vetro – La Bella Cerignola (/ 3 kg)
- `olive-nere-con-nocciolo-5-kg.jpg` — Olive Nere con Nocciolo (/ 5 kg)
- `olive-nere-verdi-con-nocciolo-3-kg.jpg` — Olive Nere/Verdi con Nocciolo (/ 3 kg)
- `olive-taggiasche-5-kg.jpg` — Olive Taggiasche (/ 5 kg)
- `olive-schiacciate-3-kg.jpg` — Olive Schiacciate (/ 3 kg)
- `capperi-al-sale-kg.jpg` — Capperi al Sale (/ kg)
- `capperoni-con-stelo-kg.jpg` — Capperoni con Stelo (/ kg)
- `pomodori-secchi-3-kg.jpg` — Pomodori Secchi (/ 3 kg)
- `pomodorini-la-rosina-400-gr.jpg` — Pomodorini – La Rosina (/ 400 gr)
- `filetti-di-acciughe-720-gr.jpg` — Filetti di Acciughe (/ 720 gr)
- `peperoni-ripieni-al-tonno-3-kg.jpg` — Peperoni Ripieni al Tonno (/ 3 kg)
- `scarole-condite-kg.jpg` — Scarole Condite (/ kg)
- `melanzane-arrostite-vaschetta-2-kg.jpg` — Melanzane Arrostite (vaschetta) (/ 2 kg)
- `melanzane-sott-olio-3-kg.jpg` — Melanzane sott'olio (/ 3 kg)
- `funghi-misti-alla-contadina-3-kg.jpg` — Funghi Misti alla Contadina (/ 3 kg)

### Dulces

- `pastiera-napoletana-kg.jpg` — Pastiera Napoletana (/ kg)
- `torta-pistacchio-e-cioccolato-bianco-x.jpg` — Torta Pistacchio e Cioccolato Bianco (Precio a consultar)
- `torta-cioccolato-bianco-e-nero-x.jpg` — Torta Cioccolato Bianco e Nero (Precio a consultar)
- `cannoli-mignon-mix-15-pz.jpg` — Cannoli Mignon Mix (/ 15 pz)
- `apolline-napoletane-mignon-mix-15-pz.jpg` — Apolline Napoletane Mignon Mix (/ 15 pz)
- `sbriciolona-al-cioccolato-2-kg.jpg` — Sbriciolona al Cioccolato (/ 2 kg)
- `sbriciolona-alla-marmellata-kg.jpg` — Sbriciolona alla Marmellata (/ kg)
- `occhi-di-bue-mix-6-pz.jpg` — Occhi di Bue Mix (/ 6 pz)
- `zuppetta-millefoglie-nutella-6-pz.jpg` — Zuppetta / Millefoglie Nutella (/ 6 pz)
- `savoiardi-pz.jpg` — Savoiardi (/ pz)
- `mulino-bianco-macine-pz.jpg` — Mulino Bianco Macine (/ pz)
- `mulino-bianco-gallette-pz.jpg` — Mulino Bianco Gallette (/ pz)
- `mulino-bianco-spicchi-di-sole-pz.jpg` — Mulino Bianco Spicchi di Sole (/ pz)
- `mulino-bianco-cuor-di-mele-pz.jpg` — Mulino Bianco Cuor di Mele (/ pz)
- `mulino-bianco-abbracci-pz.jpg` — Mulino Bianco Abbracci (/ pz)
- `mulino-bianco-fette-biscottate-pz.jpg` — Mulino Bianco Fette Biscottate (/ pz)
- `pan-di-stelle-pz.jpg` — Pan di Stelle (/ pz)
- `gocciole-pavesi-pz.jpg` — Gocciole Pavesi (/ pz)
- `buondi-motta-classico-cioccolato-ciliegia-pz.jpg` — Buondì Motta Classico/Cioccolato/Ciliegia (/ pz)
- `girella-motta-pz.jpg` — Girella Motta (/ pz)
- `kinder-delice-pz.jpg` — Kinder Delice (/ pz)
- `kinder-brioches-latte-pz.jpg` — Kinder Brioches Latte (/ pz)
- `kinder-pancioc-pz.jpg` — Kinder Pancioc (/ pz)
- `kinder-colazione-piu-pz.jpg` — Kinder Colazione Più (/ pz)

### Pastelería

- `crema-di-pistacchio-master-martini-irca-13-kg.jpg` — Crema di Pistacchio Master Martini (IRCA) (/ 13 kg)
- `crema-di-pistacchio-master-martini-irca-5-kg.jpg` — Crema di Pistacchio Master Martini (IRCA) (/ 5 kg)
- `crema-di-pistacchio-master-martini-irca-5-kg-b.jpg` — Crema di Pistacchio Master Martini (IRCA) (/ 5 kg)
- `crema-di-nocciola-master-martini-irca-13-kg.jpg` — Crema di Nocciola Master Martini (IRCA) (/ 13 kg)
- `crema-di-nocciola-bianca-13-kg.jpg` — Crema di Nocciola Bianca (/ 13 kg)
- `nutella-ferrero-3-kg.jpg` — Nutella Ferrero (/ 3 kg)
- `nutkao-bianca-3-kg.jpg` — Nutkao Bianca (/ 3 kg)
- `crema-vaniglia-5-kg.jpg` — Crema Vaniglia (/ 5 kg)
- `crema-vaniglia-13-kg.jpg` — Crema Vaniglia (/ 13 kg)
- `gelatina-6-kg.jpg` — Gelatina (/ 6 kg)
- `granella-di-pistacchio-kg.jpg` — Granella di Pistacchio (/ kg)
- `granella-di-nocciola-kg.jpg` — Granella di Nocciola (/ kg)
- `lievito-lievital-confezione.jpg` — Lievito Lievital (/ confezione)
- `cannoncini-a-sfoglia-kg.jpg` — Cannoncini a Sfoglia (/ kg)
- `cannoli-siciliani-mignon-kg.jpg` — Cannoli Siciliani Mignon (/ kg)
- `cannoli-siciliani-grandi-kg.jpg` — Cannoli Siciliani Grandi (/ kg)
- `cannoli-croccanti-kg.jpg` — Cannoli Croccanti (/ kg)
- `apolline-vuote-kg.jpg` — Apolline Vuote (/ kg)
- `tartellette-grandi-100-pz.jpg` — Tartellette Grandi (/ 100 pz)
- `tartellette-mignon-100-pz.jpg` — Tartellette Mignon (/ 100 pz)

### Para pizzería

- `box-pizza-24-24-100-pz.jpg` — Box Pizza 24×24 (/ 100 pz)
- `box-pizza-33-33-100-pz.jpg` — Box Pizza 33×33 (/ 100 pz)
- `box-pizza-45-45-54-pz.jpg` — Box Pizza 45×45 (/ 54 pz)
- `box-pizza-34-56-50-pz.jpg` — Box Pizza 34×56 (/ 50 pz)
- `base-pizza-30-40-2-pz.jpg` — Base Pizza 30×40 (/ 2 pz)
- `base-pizza-30-2-pz.jpg` — Base Pizza 30 (/ 2 pz)
- `base-pizza-napoli-2-pz.jpg` — Base Pizza Napoli (/ 2 pz)
- `mezzo-panuozzo-2-pz.jpg` — Mezzo Panuozzo (/ 2 pz)
- `panuozzo-intero-2-pz.jpg` — Panuozzo Intero (/ 2 pz)
- `marenna-4-pz.jpg` — Marenna (/ 4 pz)

### Vinos

- `falanghina-cantina-corvino-san-valentino-torio-75-cl.jpg` — Falanghina – San Valentino Torio – Cantina Corvino (/ 75 cl)
- `falanghina-cantina-corvino-san-valentino-torio-25-cl.jpg` — Falanghina – San Valentino Torio – Cantina Corvino (/ 25 cl)
- `aglianico-cantina-corvino-san-valentino-torio-75-cl.jpg` — Aglianico – San Valentino Torio – Cantina Corvino (/ 75 cl)
- `aglianico-cantina-corvino-san-valentino-torio-25-cl.jpg` — Aglianico – San Valentino Torio – Cantina Corvino (/ 25 cl)
- `falanghina-36-casali-75-cl.jpg` — Falanghina – 36 Casali (/ 75 cl)
- `aglianico-36-casali-75-cl.jpg` — Aglianico – 36 Casali (/ 75 cl)
- `spumante-millesimato-75-cl.jpg` — Spumante Millesimato (/ 75 cl)
- `prosecco-italiano-75-cl.jpg` — Prosecco Italiano (/ 75 cl)

### Cervezas y bebidas

- `estathe-limone-24-pz.jpg` — Estathé Limone (/ 24 pz)
- `estathe-pesca-24-pz.jpg` — Estathé Pesca (/ 24 pz)
- `estathe-brik-limone-72-pz.jpg` — Estathé Brik Limone (/ 72 pz)
- `estathe-brik-pesca-72-pz.jpg` — Estathé Brik Pesca (/ 72 pz)
- `tennent-s-33-cl.jpg` — Tennent's (/ 33 cl)
- `peroni-66-cl.jpg` — Peroni (/ 66 cl)
- `peroni-33-cl.jpg` — Peroni (/ 33 cl)
- `menabrea-33-cl.jpg` — Menabrea (/ 33 cl)
- `nastro-azzurro-pz.jpg` — Nastro Azzurro (/ pz)
- `ichnusa-non-filtrata-33-cl.jpg` — Ichnusa Non Filtrata (/ 33 cl)
- `ichnusa-non-filtrata-66-cl.jpg` — Ichnusa Non Filtrata (/ 66 cl)
- `birra-messina-sale-50-cl.jpg` — Birra Messina Sale (/ 50 cl)
- `moretti-33-cl.jpg` — Moretti (/ 33 cl)
- `ceres-33-cl.jpg` — Ceres (/ 33 cl)