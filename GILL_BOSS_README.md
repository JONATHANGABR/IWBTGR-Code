# GILL — Boss Fight completa (Street Fighter III: 3rd Strike)

Boss final **extremamente poderoso** adicionado ao IWBTGR. Gill tem o corpo
metade **fogo (vermelho)** / metade **gelo (azul)**, HUD cinematográfico, falas,
teleporte (`TP Init` / `TP End`), todos os poderes, queda + **ressurreição**
(uma vez) e uma **fase final** agressiva.

> Você disse que vai adicionar os sprites. Este doc explica **exatamente** quais
> sprites substituir, como nomear os frames e onde mexer para ajustar dificuldade.
> O código já está 100% funcional com **sprites placeholder** (quadrados coloridos)
> — o projeto abre e o boss já é jogável.

---

## 1. Como testar agora

A sala **`rGillBoss`** já está criada e registrada. Para entrar nela:

- **Opção A (warp):** coloque um objeto `warp` em qualquer sala e, no *creation code*
  da instância, escreva `roomTo=rGillBoss`. Ao tocar no warp, você cai na arena do Gill.
- **Opção B (código/debug):** chame `room_goto(rGillBoss)` de um trigger/debug.

A arena já vem com chão sólido, paredes `blockKill` (matam se você sair da arena)
e um `playerStart`. O Gill aparece sozinho no centro.

---

## 2. Objetos criados (pasta `objects/`)

| Objeto | Função |
|---|---|
| `Gill` | **Controlador principal.** Máquina de estados, vida, fases, IA, falas, draw. |
| `GillHitbox` | Zona do corpo que recebe os tiros do jogador (aplica dano, dispara o *stagger*). |
| `GillHUD` | HUD: barra de vida grande + nome "GILL" + indicador de fase + caixa de falas + flash de tela + faixas cinematográficas. |
| `GillTPInit` | Efeito de **sumir** (energia vermelha + azul) ao iniciar o teleporte. |
| `GillTPEnd` | Efeito de **reaparecer** no novo local. |
| `GillFireball` | Projétil de **fogo** (PYROKINESIS). |
| `GillIceShard` | Projétil de **gelo** (CRYOKINESIS) — reto ou chuva do céu. |
| `GillIcePillar` | Pilar de gelo que **erupe do chão** com telegrafo. |
| `GillMeteorWarn` | Aviso visual de onde o meteoro vai cair. |
| `GillMeteor` | Meteoro de energia (METEOR STRIKE) — cai e explode. |
| `GillSeraphicWave` | Parede de energia divina do SERAPHIC WING (com frestas seguras). |
| `GillParticle` | Partícula genérica (cor/velocidade definidas na criação). |
| `GillOrb` | Orb de vitória (salva o progresso ao tocar). |

**Scripts criados (pasta `scripts/`):** `gill_snd`, `gill_sndp` (tocam som só se o
som existir — **não dá crash** se faltar), `cdBase`, `gillTPChance`,
`gillPickAttack`, `gillRunAction` (IA — rodam no contexto do Gill).

---

## 3. Sprites para você substituir (pasta `sprites/`)

Cada sprite é uma **pasta** com `0.png`, `1.png`, ... (frames) + um `sprite.txt`.
Para colocar sua arte: **substitua os PNGs** mantendo os nomes `0.png`, `1.png`, ...
e ajuste o `frames=N` no `sprite.txt` para o número de frames.

| Sprite | Tamanho (px) | Origem (x,y) | O que é |
|---|---|---|---|
| `sprGill` | 64×96 | **(32, 96)** base-centro | O corpo do Gill (vermelho/azul). **O mais importante.** |
| `sprGillHitbox` | 80×150 | (40, 150) base-centro | Máscara de colisão do corpo (invisível). Ajuste ao tamanho real do Gill. |
| `sprGillFireball` | 28×28 | (14, 14) centro | Bola de fogo. |
| `sprGillIceShard` | 24×28 | (12, 14) | Fragmento de gelo. |
| `sprGillIcePillar` | 48×80 | **(24, 80)** base-centro | Pilar de gelo (cresce de baixo p/ cima). |
| `sprGillMeteor` | 44×44 | (22, 22) centro | Meteoro. |
| `sprGillParticle` | 10×10 | (5, 5) centro | Partícula (cor vem do código). |
| `sprGillSeraphicWave` | 8×8 | (4, 4) centro | Caixa da onda do Seraphic (é escalada em tempo real). |

**Dicas de arte:**
- O `Gill` usa uma escala `gScale` (padrão `1.8`). Se seu sprite tiver tamanho
  diferente, basta mudar `gScale` no topo do `Create` do `Gill` — o Gill, a
  hitbox e o contato são todos proporcionais a ela.
- A **origem base-centro** do `sprGill` e do `sprGillIcePillar` é importante para
  eles ficarem apoiados no chão. Mantenha a origem na base.
- Quer animar o Gill (idle/ataque/dano)? Hoje o corpo usa `image_speed=0` (frame
  fixo). Você pode adicionar frames no `sprGill` e ligar `image_speed` no `Create`,
  ou quebrar em vários sprites e trocar `sprite_index` por estado.

---

## 4. As fases da luta

| Fase | Disparada em | Comportamento |
|---|---|---|
| **I — Início** | começo | Fogo/gelo básicos, projéteis simples. O jogador aprende os padrões. |
| **II — Poder Elemental** | 70% de vida | Combina fogo + gelo com mais frequência. |
| **III — Teleporte** | 45% | Usa `TP Init`/`TP End` para aparecer perto/atrás do jogador e atacar de surpresa. |
| **IV — Meteor Strike** | 25% | Meteoros caem em várias posições (avisos antes). |
| **V — Seraphic Wing** | 18% (vida baixa) | Disponibiliza o ataque supremo Seraphic Wing. |
| **VI — Queda** | vida = 0 (1ª vez) | Gill cai, parece derrotado... e então **ressuscita**. |
| **FINAL — Ira Divina** | após ressuscitar | Muito mais agressivo: teleporte constante, combos, meteor, seraphic. |

> A **ressurreição** acontece **uma única vez**. Na segunda vez que a vida zerar,
> ele é derrotado de verdade e solta o `GillOrb`.

**Janela de dano (stagger):** se o jogador causar muito dano rápido
(`stunThreshold`, padrão 16), o Gill interrompe o ataque, perde o equilíbrio e
fica **vulnerável** por ~2,5s. Isso cria as oportunidades de dano.

---

## 5. Ajustar dificuldade (ele é propositalmente **muito difícil**)

Tudo fica no topo do `Create` do objeto **`Gill`** (`objects/Gill.gml`):

```gml
maxhp=180          // vida. Maior = mais difícil. (ressuscita p/ maxhp de novo)
stunThreshold=16   // dano rápido que derruba o Gill (menor = mais janelas p/ jogador)
```

Velocidade/agressividade por fase: script **`cdBase`** (intervalo entre ataques;
fase final = `30`, bem agressivo). Frequência de teleporte: script **`gillTPChance`**.

---

## 6. Adicionar música e sons

O Gill **não força nenhuma música** (para não dar erro). Para colocar a tema do
boss, edite `scripts/room_song.gml` e adicione:

```gml
case rGillBoss:  return "nome_do_arquivo_sem_extensao"
```

(o arquivo de som deve estar na pasta `data\` do jogo, como `.ogg`/`.wav`).

Os efeitos sonoros usam **`gill_snd("nome")`**, que só toca se o som existir
(não dá crash se faltar). Os sons referenciados: `hit` e `snd_boom` (estes já
existem no jogo). Para sons próprios do Gill, adicione os arquivos em `data\` e
troque as chamadas `gill_snd(...)` pelo nome desejado.

---

## 7. Arquitetura resumida (caso queira editar o comportamento)

- `Gill.Step_0` é uma **máquina de estados** (`switch (state)`):
  `intro → combat → teleport / seraphic_prep / seraphic_fire → dead → resurrect → final_intro → defeated`.
- A IA de combate escolhe ações em `combat`: fogo, gelo, combo, meteor, teleporte
  e seraphic (pesos por fase, em `gillPickAttack`/`gillTPChance`).
- A execução de cada ataque é orientada por um contador `atime`
  (script `gillRunAction`): em frames específicos ele dispara os projéteis.
- O `GillHitbox` recebe tiros, aplica dano em `Gill.hp` e dispara o *stagger*.
- O `GillHUD` apenas **lê** as variáveis do `Gill` (vida, fase, fala, flash) e desenha.
- Screen shake funciona via `view_xview[0]` (o `ViewMover` do jogo já usa isso).

Bom combate — e não subestime a fase final. 🜂🜄
