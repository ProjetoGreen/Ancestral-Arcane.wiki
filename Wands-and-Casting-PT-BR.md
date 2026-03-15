# Varinhas e Conjuracao

Esta pagina descreve a direcao planejada de identidade e balanceamento das varinhas na wiki. A parte de crafting fica separada em [Receitas de Criacao (Crafting)](Crafting-Recipes-PT-BR).
✓ Parte deste comportamento ainda nao esta no mod do jeito final, mas vou adicionar em breve.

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

Na pratica, o estado `D` passa a significar tanto "carga maxima" quanto "solte logo".
✓ Este limite ainda nao esta no mod do jeito final, mas vou adicionar em breve.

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

## Veja Tambem

- [Receitas de Criacao (Crafting)](Crafting-Recipes-PT-BR)
- [Mesa de Forja Arcana](Arcane-Smithing-Table-PT-BR)
- [Lista de Feiticos](List-of-Spells-PT-BR)
