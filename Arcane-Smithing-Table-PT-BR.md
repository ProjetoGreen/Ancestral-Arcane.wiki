# Mesa de Forja Arcana

A **Mesa de Forja Arcana** é a estação central do Ancestral Arcane. Ela começa no **nível 1 da mesa** e concentra a inscrição de grimórios, a inscrição de runas, os upgrades de runa, o vínculo com varinhas, a remoção de runas de varinhas e a recuperação de livros esquecidos.

## Interface

A mesa usa:

- **Entrada 1:** Item base
- **Entrada 2:** Item secundário
- **Entrada 3:** Material ou catalisador
- **Saída:** Resultado ou confirmação de upgrade

## Upgrades da Mesa

Cada mesa colocada no mundo guarda o próprio nível, de **1 a 5**.

- **Nível 1 -> 2:** `2 Fragmentos de Ametista + 4 Lingotes de Cobre`
- **Nível 2 -> 3:** `2 Fragmentos de Eco + 4 Lingotes de Ferro`
- **Nível 3 -> 4:** `1 Flor do Coro + 4 Lingotes de Ouro`
- **Nível 4 -> 5:** `2 Sucatas de Netherita + 2 Fragmentos de Eco`

Quando a combinação é válida, o slot de saída mostra um item de confirmação. Ao retirá-lo, o upgrade é aplicado.

## Operações Suportadas

### 1. Pergaminho -> Grimório de Feitiço

Coloque um **Grimório Vazio** e um **Pergaminho** nos dois primeiros slots.

- O grimório resultante mantém o tier do grimório vazio usado.
- Um grimório de feitiço novo começa com `tier * 2` usos.

### 2. Grimório de Feitiço -> Runa Inscrita

Coloque uma **Runa Vazia** e um **Grimório de Feitiço** nos dois primeiros slots.

- Runas brutas não funcionam aqui; a runa precisa já estar purificada.
- O tier da runa precisa ser **maior ou igual** ao tier do grimório.
- A runa resultante recebe o feitiço do grimório.
- A runa inscrita começa com:
  - nível do feitiço = tier do grimório
  - `charges = tier * 10`
  - `dirty = 0`
- Cada inscrição consome **1 uso** do grimório.

### 3. Upgrade de Runa Vazia

Coloque uma **Runa Vazia** na Entrada 1 e um catalisador na Entrada 3.

Catalisadores suportados:

- `Blaze Powder`
- `Quartzo`
- `Lágrima de Ghast`

Regras:

- Apenas runas vazias e não-brutas podem ser aprimoradas.
- Uma runa só pode manter **uma família de upgrade** por vez.
- O nível do upgrade é limitado por `min(3, tier da runa)`.

### 4. Vincular uma Runa a uma Varinha

Coloque uma **Varinha** na Entrada 1 e uma **Runa Inscrita** na Entrada 2.

- A varinha não pode já conter uma runa.
- O resultado é a varinha com a runa armazenada dentro dela.

### 5. Remover a Runa de uma Varinha

Coloque apenas uma **Varinha** na Entrada 1.

- A saída é a varinha sem runa vinculada.
- A runa armazenada volta para o inventário do jogador ou cai no chão se não houver espaço.

### 6. Recuperar um Livro de Magia Esquecido

Coloque um **Livro de Magia Esquecido** na Entrada 1 e **Poeira de Glowstone** na Entrada 3.

- Tier I custa `8 Poeiras de Glowstone`
- Tier II+ custa `tier * 16 Poeiras de Glowstone`

Nota sobre o comportamento atual:

- O resultado atual é a **casca de um grimório vazio** do tier armazenado.

## Notas Sobre o Comportamento Atual

- Grimórios de Tier II+ viram um **Livro de Magia Esquecido** um tier abaixo quando chegam a `0` usos.
- Grimórios de Tier I atualmente se desfazem em `8 Poeiras de Glowstone` em vez de gerar um livro esquecido.
- O nível da mesa fica salvo na entidade do bloco, então mesas diferentes podem estar em níveis diferentes.

## Veja Também

- [Receitas de Criação](Crafting-Recipes-PT-BR)
- [Runas e Grimórios](Runes-and-Grimoires-PT-BR)
- [Varinhas e Conjuração](Wands-and-Casting-PT-BR)
