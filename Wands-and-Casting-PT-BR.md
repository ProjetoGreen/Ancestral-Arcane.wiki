# Varinhas e Conjuração

## Como Ler Esta Página

Esta página descreve as regras e a direção de design final das varinhas no Ancestral Arcane.

## Wand Tiers

As varinhas sao definidas pelo material do catalisador.

O material define:

- eficiencia da canalizacao
- afinidade magica
- tolerancia a impureza
- estabilidade do cast

## Tabela de Tiers

| Tier | Varinha | Canalizacao | Reuso | Afinidade |
|:---:|:---|:---:|:---:|:---|
| I | `flint_wand` | `70%` | `5` | fogo |
| II | `copper_wand` | `80%` | `4` | eletricidade |
| III | `iron_wand` | `85%` | `3` | neutro |
| IV | `golden_wand` | `95%` | `3` | neutro |
| V | `diamond_wand` | `100%` | `1` | quebra de blocos |
| V | `emerald_wand` | `100%` | `1` | cura |
| V | `netherite_wand` | `100%` | `1` | eletricidade |

Diamante, Esmeralda e Netherite formam os tres caminhos de varinha de alto nivel: mesma canalizacao maxima, especialidades diferentes.

## O Que Cada Atributo Faz

### Canalizacao

Canalizacao e o multiplicador aplicado ao poder da runa.

Exemplo:

```text
runa dano = 10

flint (70%)
-> dano real = 7

netherite (100%)
-> dano real = 10
```

### Reuso

Reuso representa quanta impureza a runa aguenta antes de perder nivel.

| Material | Limite de impureza |
|:---|:---:|
| flint | `5` |
| copper | `4` |
| iron | `3` |
| gold | `3` |
| diamond | `1` |
| emerald | `1` |
| netherite | `1` |

O desgaste da runa tambem muda conforme a diferenca entre o tier da runa e o tier da varinha:

- varinha `2+` tiers acima da runa: `0.5` de desgaste por conjuracao
- varinha no mesmo tier, ou `+1`: `1` de desgaste por conjuracao
- varinha abaixo do tier da runa: `2` de desgaste por conjuracao

### Afinidade

Algumas varinhas sao pensadas para funcionar melhor com certas familias de feitico.

| Varinha | Bonus |
|:---|:---|
| flint | magias de fogo |
| copper | magias de tempestade |
| diamond | quebra de blocos |
| emerald | cura |
| netherite | tempestade |

Isso pode reduzir:

- custo
- tempo de conjuracao
- ganho de impureza

## Durabilidade das Varinhas

Cada varinha tambem possui uma durabilidade propria, separada da runa equipada.

Essa durabilidade representa o desgaste fisico do canalizador durante as conjuracoes.

| Varinha | Tier | Durabilidade base | Durabilidade com couro |
|:---|:---:|:---:|:---:|
| `flint_wand` | I | `64` | `128` |
| `copper_wand` | II | `128` | `256` |
| `iron_wand` | III | `250` | `500` |
| `golden_wand` | IV | `96` | `192` |
| `diamond_wand` | V | `1561` | `3122` |
| `emerald_wand` | V | `384` | `768` |
| `netherite_wand` | V | `2031` | `4062` |

- `Heartstone` causa apenas `1` de desgaste na varinha, mesmo sendo uma magia especial
- `Invocar Lobos` aplica o desgaste normal da varinha uma vez por cast

## Upgrade com Empunhadura de Couro

Cada varinha base pode ter:

`_wand_leather_grip`

Isso representa:

- melhor ergonomia
- cast mais estavel
- maior durabilidade fisica da varinha

Efeito sugerido:

- `-10%` tempo de conjuracao
- `+1` reuso
- `2x` durabilidade da varinha

## Variantes de Varinha

As varinhas agora seguem uma linha de variantes mais clara.

### 1. Varinha normal

- possui uma runa ativa
- segue o comportamento mais simples do sistema
- trocar a runa e mais rigido e menos pratico

Essa e a variante base para quem quer apenas canalizar um feitiço.

### 2. Varinha com Empunhadura de Couro

- e a primeira variante modular
- a empunhadura de couro representa ergonomia e manutencao arcana melhor
- a troca de runa passa a ser uma operacao central da Mesa de Forja Arcana

Leitura de design:

- varinha comum = ferramenta mais fixa
- varinha com couro = ferramenta mais adaptavel

### 3. Varinha com Couro + Fragmento de Todo Conhecimento

- essa e a variante de troca rapida
- o `Fragmento de Todo Conhecimento` remove a dependencia total da mesa para trocar runas
- a mesa continua sendo o lugar onde essa variante e preparada

Esta é a versão pensada para uso em campo, exploração e resposta rápida.

### 4. Varinha modular avançada

Esta é a linha futura da varinha com maior capacidade arcana.

- continua sendo uma varinha baseada em runas
- nao substitui a funcao das runas por grimorios
- permite expansao de capacidade e configuracao mais avancada

Regra planejada para os grimorios acoplados:

- a varinha modular avancada pode receber ate `3` **Grimorios Vazios Tier V**
- esses grimorios nao encantam a varinha por si so
- eles funcionam como expansao de capacidade interna da varinha
- com isso, a varinha passa a suportar ate `3` runas equipadas ao mesmo tempo

Selecao da runa ativa:

- a varinha mantem apenas `1` runa ativa por vez
- o jogador troca o slot ativo manualmente com `Shift + clique direito`
- a troca de runa ativa nao deve acontecer durante a canalizacao
- o tooltip da varinha deve indicar algo como `Runa Ativa: 1/3`, `2/3` ou `3/3`

- varinha = canalizador que escolhe qual runa ativa sera usada na conjuracao

## Visuais de Carga do Cast

Os sprites da varinha tambem ajudam o jogador a perceber o carregamento durante a conjuracao.

*Exemplo: estados de cast da Varinha de Diamante*

| Idle | A | B | C | D |
|:---:|:---:|:---:|:---:|:---:|
| <img src="imgs/wands/diamond_wand.png" width="32"> | <img src="imgs/wands/diamond_wand_cast_a.png" width="32"> | <img src="imgs/wands/diamond_wand_cast_b.png" width="32"> | <img src="imgs/wands/diamond_wand_cast_c.png" width="32"> | <img src="imgs/wands/diamond_wand_cast_d.png" width="32"> |

- `A`: carga inicial
- `B`: carga aumentando
- `C`: carga alta
- `D`: carga maxima / pronto para soltar

A mesma logica visual existe para os outros materiais de varinha, ajudando o player a entender se o cast ainda esta carregando.

## Limite de Espera do Cast

Depois de chegar ao ultimo estagio de carga, o cast nao deve poder ficar esperando para sempre.

Comportamento planejado:

- a varinha pode ficar um curto tempo na carga maxima
- depois dessa janela de espera, o feitiço deve ser solto ou colapsar
- isso evita pre-charge infinito sem risco antes do lancamento
- `Heartstone` e outros feitiços especiais de retorno podem usar essa janela final como gatilho valido em vez de colapso

Na prática, o jogador lê `D` tanto como "totalmente carregado" quanto como "solte logo".

## Relacao com a Mesa Arcana

A Mesa de Forja Arcana e a estacao principal para:

- inserir runas em varinhas
- remover runas de varinhas
- manter varinhas com couro
- preparar a variante com `Fragmento de Todo Conhecimento`

Ou seja:

- a varinha comum ainda funciona como canalizador simples
- a varinha com couro passa a depender da mesa para manutencao
- a variante com fragmento nasce na mesa, mas depois ganha autonomia maior
- a varinha modular avancada usa a mesa para receber e organizar seus slots internos de runa

## Leitura Simples

| Tier | Filosofia |
|:---|:---|
| Flint | magia primitiva |
| Copper | descoberta eletrica |
| Iron | magia estavel |
| Gold | canalizacao refinada |
| Diamond | precisao |
| Emerald | vida |
| Netherite | magia absoluta |

O código atual segue o comportamento descrito neste documento.

## Veja Também

- [Receitas de Criação (Crafting)](Crafting-Recipes-PT-BR)
- [Mesa de Forja Arcana](Arcane-Smithing-Table-PT-BR)
- [Lista de Feitiços](List-of-Spells-PT-BR)
