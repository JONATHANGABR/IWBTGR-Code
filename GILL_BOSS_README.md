# GILL — Boss Fight completa (Street Fighter III: 3rd Strike)

Boss final **extremamente poderoso** adicionado ao IWBTGR. Gill tem o corpo
metade **fogo (vermelho)** / metade **gelo (azul)**, HUD cinematográfico, falas,
teleporte (`TP Init` / `TP End`), todos os poderes, queda + **ressurreição**
(uma vez) e uma **fase final** agressiva.

> Você disse que vai adicionar os sprites (com **nomes próprios**), então eu
> **removi todos os sprites placeholder** que havia gerado. O código aponta tudo
> para `spr1x1` (sprite genérico invisível) com um comentário
> `// === SPRITE ... (substitua pelo seu) ===` marcando exatamente onde plugar o
> seu. Assim **o projeto compila sem erro** e você só troca cada `sprite_index`
> pelo seu sprite. Veja a seção 3.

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

## 3. Sprites — VOCÊ adiciona (os placeholders foram removidos)

Os sprites placeholder que o agente gerou foram **removidos**, para você colocar
os seus com **nomes próprios** sem conflito. Todo o código referencia sprites via
`spr1x1` (placeholder genérico) + um comentário `// === SPRITE ... (substitua pelo
seu) ===` indicando o ponto exato de plugar o seu.

**Como adicionar o seu sprite (passo a passo):**

1. Crie a pasta em `sprites/` com o nome que quiser, ex.: `sprites/sprMeuGill/`
   contendo `0.png`, `1.png`, … (frames) + um `sprite.txt` (veja um exemplo em
   qualquer `sprites/spr*/sprite.txt` do projeto: `frames=`, `origin_x/y`, bbox…).
2. **Registre** o sprite adicionando o nome em **uma nova linha** no final de
   `sprites/index.yyd` e em `sprites/tree.yyd` (ex.: `|sprMeuGill` na raiz, ou
   dentro de uma pasta `+GILL`). A posição/linha vira o ID do recurso.
3. No objeto correspondente (tabela abaixo), troque a linha
   `sprite_index=spr1x1   // placeholder` por `sprite_index=seu_sprite`, e ajuste
   a `sprite=` no `.txt` do objeto para o mesmo nome.

| Objeto (onde plugar) | O que é | Tamanho / origem sugeridos |
|---|---|---|
| `Gill` (`Gill.gml` Create) | corpo do Gill (vermelho/azul) | ~64×96, origem **base-centro (32,96)** |
| `GillHitbox` | máscara de colisão do corpo (invisível) | do tamanho do corpo, origem base-centro |
| `GillFireball` | bola de fogo | ~28×28, centro |
| `GillIceShard` | fragmento de gelo | ~24×28, centro |
| `GillIcePillar` | pilar de gelo (erupe do chão) | ~48×80, origem **base-centro (24,80)** |
| `GillMeteor` | meteoro | ~44×44, centro |
| `GillParticle` | partícula (cor via código) | ~10×10, centro |
| `GillSeraphicWave` | onda do Seraphic Wing | **~8×8, centro (4,4)** — é escalada em tempo real |

**Dicas:**
- O corpo do Gill usa a escala `gScale` (padrão `1.8`). Se seu sprite tiver tamanho
  diferente, ajuste `gScale` no topo do `Create` do `Gill` — Gill, hitbox e contato
  são proporcionais a ela.
- A **origem base-centro** do corpo e do pilar de gelo é importante para ficarem
  apoiados no chão. Mantenha a origem na base.
- O `GillSeraphicWave` é escalado em tempo real assumindo ~8×8. Se usar outro
  tamanho, ajuste os `image_xscale`/`image_yscale` no estado `seraphic_fire`
  (`Gill.gml`).
- Quer animar o Gill (idle/ataque/dano)? Hoje o corpo usa `image_speed=0`. Você
  pode adicionar frames e ligar `image_speed`, ou quebrar em vários sprites e
  trocar `sprite_index` por estado.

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
