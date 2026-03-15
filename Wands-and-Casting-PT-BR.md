# Varinhas e Conjuracao

Esta pagina descreve a direcao planejada de identidade e balanceamento das varinhas na wiki. A parte de crafting fica separada em [Receitas de Criacao (Crafting)](Crafting-Recipes-PT-BR).
✓ Parte deste comportamento ainda nao esta no mod do jeito final, mas vou adicionar em breve.

## Como Ler Esta Página

- Esta página mistura regras já reconhecíveis no mod com a direção de design final das varinhas.
- Sempre que uma parte ainda depender de implementação futura, isso será marcado com `✓`.
- Quando a wiki falar de variantes modulares ou troca rápida, leia isso como alvo de design, não como comportamento final já fechado no código.

## Wand Tiers

As varinhas sao definidas pelo material do catalisador.

O material define:

- eficiencia da canalizacao
- afinidade magica
- tolerancia a impureza (`reuse`)
- estabilidade do cast

## Tabela de Tiers

| Tier | Wand | Canalizacao | Reuse | Afinidade |
|:---:|:---|:---:|:---:|:---|
| I | `flint_wand` | `70%` | `5` | fogo |
| II | `copper_wand` | `80%` | `4` | eletricidade |
| III | `iron_wand` | `85%` | `3` | neutro |
| IV | `golden_wand` | `95%` | `3` | neutro |
| V | `diamond_wand` | `100%` | `1` | block breaker |
| V | `emerald_wand` | `100%` | `1` | heal |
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

### Reuse

Reuse representa quanto dirty a runa aguenta antes de perder nivel.

| Material | Limite de dirty |
|:---|:---:|
| flint | `5` |
| copper | `4` |
| iron | `3` |
| gold | `3` |
| diamond | `1` |
| emerald | `1` |
| netherite | `1` |

O desgaste da runa tambem muda conforme a diferenca entre o tier da runa e o tier da wand:

- wand `2+` tiers acima da runa: `0.5` de desgaste por cast
- wand no mesmo tier, ou `+1`: `1` de desgaste por cast
- wand abaixo do tier da runa: `2` de desgaste por cast

Alvo planejado de durabilidade:

- Runa Tier I: `3` usos
- Runa Tier II: `6` usos
- Runa Tier III: `9` usos
- Runa Tier IV: `12` usos
- Runa Tier V: `15` usos

✓ Esta formula final de desgaste ainda nao esta no mod do jeito final, mas vou adicionar em breve.

### Afinidade

Algumas varinhas sao pensadas para funcionar melhor com certas familias de spell.

| Wand | Bonus |
|:---|:---|
| flint | fire spells |
| copper | storm spells |
| diamond | breaker |
| emerald | heal |
| netherite | storm |

Isso pode reduzir:

- custo
- cast time
- dirty gain

## Upgrade com Empunhadura de Couro

Cada varinha base pode ter:

`_wand_leather_grip`

Isso representa:

- melhor ergonomia
- cast mais estavel

Efeito sugerido:

- `-10%` cast time
- `+1` reuse
✓ Este bonus final ainda nao esta no mod do jeito final, mas vou adicionar em breve.

## Variantes de Wand

As wands agora seguem uma linha de variantes mais clara.

### 1. Wand normal

- possui uma runa ativa
- segue o comportamento mais simples do sistema
- trocar a runa e mais rigido e menos pratico

Essa e a variante base para quem quer apenas canalizar um feitiço.

### 2. Leather Wand

- e a primeira variante modular
- a empunhadura de couro representa ergonomia e manutencao arcana melhor
- a troca de runa passa a ser uma operacao central da Mesa de Forja Arcana

Leitura de design:

- wand comum = ferramenta mais fixa
- leather wand = ferramenta mais adaptavel

### 3. Leather Wand + Fragment of All Knowledge

- essa e a variante de troca rapida
- o `Fragment of All Knowledge` remove a dependencia total da mesa para trocar runas
- a mesa continua sendo o lugar onde essa variante e preparada

Essa e a versao pensada para uso de campo, exploracao e resposta rapida.
✓ Ainda nao esta no mod do jeito final, mas vou adicionar em breve.

### 4. Wand modular avancada

Essa e a linha futura da wand com maior capacidade arcana.

Direcao planejada:

- continua sendo uma wand baseada em runas
- nao substitui a funcao das runas por grimorios
- deve permitir expansao de capacidade e configuracao mais avancada

Regra planejada para os grimorios acoplados:

- a wand modular avancada pode receber ate `3` **Grimorios Vazios Tier V**
- esses grimorios nao encantam a wand por si so
- eles funcionam como expansao de capacidade interna da wand
- com isso, a wand passa a suportar ate `3` runas equipadas ao mesmo tempo

Selecao da runa ativa:

- a wand mantem apenas `1` runa ativa por vez
- o jogador troca o slot ativo manualmente
- o formato exato do seletor ainda esta aberto, mas a direcao atual e um seletor rapido do slot ativo durante o uso

Leitura pratica:

- grimorios vazios = capacidade
- runas = feitiços realmente equipados
- wand = canalizador que escolhe qual runa ativa sera usada no cast

✓ Essa variante ainda nao esta no mod do jeito final, mas vou adicionar em breve.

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

Na pratica, o estado `D` passa a significar tanto "carga maxima" quanto "solte logo".
✓ Este limite ainda nao esta no mod do jeito final, mas vou adicionar em breve.

## Relacao com a Mesa Arcana

A Mesa de Forja Arcana e a estacao principal para:

- inserir runas em wands
- remover runas de wands
- manter leather wands
- preparar a variante com `Fragment of All Knowledge`

Ou seja:

- a wand comum ainda funciona como canalizador simples
- a leather wand passa a depender da mesa para manutencao
- a variante com fragmento nasce na mesa, mas depois ganha autonomia maior
- a wand modular avancada usa a mesa para receber e organizar seus slots internos de runa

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

## Nota Sobre o Codigo Atual

O codigo atual ainda nao aplica todo o comportamento acima. Esta pagina registra a direcao de balanceamento pretendida para a proxima fase de implementacao.
✓ O restante dessa direcao ainda nao esta no mod do jeito final, mas vou adicionar em breve.

## Resumo de Estado

- **Ja reconhecivel no mod:** varinhas por material, estados visuais de cast e vinculo com runas
- **Em consolidacao de design:** desgaste final por tier, leather wand, fragmento de troca rapida e wand modular avancada

## Veja Tambem

- [Receitas de Criacao (Crafting)](Crafting-Recipes-PT-BR)
- [Mesa de Forja Arcana](Arcane-Smithing-Table-PT-BR)
- [Lista de Feiticos](List-of-Spells-PT-BR)
