# Mesa de Forja Arcana

A **Mesa de Forja Arcana** é a estação central do Ancestral Arcane. Ela começa no **nível 1 da mesa** e concentra a inscrição de grimórios, a inscrição de runas, os upgrades de runa, o vínculo com varinhas, a remoção de runas de varinhas, a recuperação de livros esquecidos e as futuras interações com varinhas modulares.

## Interface

![Exemplo da interface da Mesa de Forja Arcana](imgs/gui/arcane_table_gui_exemple.png)

A imagem abaixo mostra a leitura planejada dos slots da mesa.

A mesa usa:

- **Entrada 1:** item base
- **Entrada 2:** item secundário
- **Entrada 3:** material, catalisador ou reagente
- **Saída 4:** resultado da operação ou confirmação de upgrade
- **Upgrades 5, 6 e 7:** itens que expandem a capacidade da mesa para operações mais avançadas

Leitura rápida:

- `1 / 2 / 3` = slots principais de entrada
- `4` = slot de saída
- `5 / 6 / 7` = slots de upgrade estrutural da mesa

✓ A interface final com todos os comportamentos de upgrade ainda nao esta no mod do jeito final, mas vou adicionar em breve.

## Upgrades da Mesa

Cada mesa colocada no mundo guarda o próprio nível, de **1 a 5**.

- **Nível 1 -> 2:** `2 Fragmentos de Ametista + 4 Lingotes de Cobre`
- **Nível 2 -> 3:** `2 Fragmentos de Eco + 4 Lingotes de Ferro`
- **Nível 3 -> 4:** `1 Flor do Coro + 4 Lingotes de Ouro`
- **Nível 4 -> 5:** `2 Sucatas de Netherita + 2 Fragmentos de Eco`

Quando a combinação é válida, o slot de saída mostra um item de confirmação. Ao retirá-lo, o upgrade é aplicado.

Os upgrades instalados nesses slots servem para liberar operações mais complexas, tiers mais altos e futuras interações com varinhas avançadas.

Função planejada dos slots `5 / 6 / 7`:

- destravar operações de tier mais alto da própria mesa
- sustentar manipulação de varinhas avançadas
- servir como camada de capacidade estrutural, e não como receita principal

✓ Essa camada final de capacidade da mesa ainda nao esta no mod do jeito final, mas vou adicionar em breve.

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

### 6. Operações com Leather Wand

As varinhas com empunhadura de couro passam a ser tratadas como varinhas modulares.

#### Leather Wand normal

- a troca de runa continua centralizada na mesa
- a mesa é o lugar seguro para remover a runa atual e inserir outra
- isso diferencia a leather wand da varinha comum, que continua mais rígida

Fluxo básico:

- **Entrada 1:** leather wand
- **Entrada 2:** runa inscrita nova, se houver troca
- **Saída 4:** wand atualizada

#### Leather Wand com Fragment of All Knowledge

- o `Fragment of All Knowledge` transforma a wand em uma variante de troca rápida
- depois desse upgrade, a troca de runa deixa de depender exclusivamente da mesa
- a mesa ainda continua sendo a estação de preparo e upgrade dessa wand

Fluxo de upgrade planejado:

- **Entrada 1:** leather wand
- **Entrada 2:** `Fragment of All Knowledge`
- **Saída 4:** leather wand com troca rápida

✓ Essa variante ainda nao esta no mod do jeito final, mas vou adicionar em breve.

### 7. Operações avançadas com varinhas modulares

Essa é a camada onde a mesa deve passar a lidar com variantes mais sofisticadas de wand.

Direção planejada:

- a wand comum continua com uma runa só
- a leather wand passa a permitir manutenção arcana mais prática
- a versão com `Fragment of All Knowledge` passa a permitir troca de runa fora da mesa
- os slots `5 / 6 / 7` da mesa funcionam como suporte para essas operações mais raras
- a wand modular avancada pode receber ate `3` **Grimorios Vazios Tier V**
- cada grimorio acoplado representa um slot interno de runa
- o resultado final e uma wand com ate `3` runas equipadas, mas apenas `1` ativa por vez

Nesta fase, a mesa deixa de ser só uma bancada de conversão e passa a ser uma estação de configuração arcana.
✓ Essa camada ainda nao esta no mod do jeito final, mas vou adicionar em breve.

### 8. Recuperar um Livro de Magia Esquecido

Coloque um **Livro de Magia Esquecido** na Entrada 1 e **Poeira de Glowstone** na Entrada 3.

- Tier I custa `8 Poeiras de Glowstone`
- Tier II+ custa `tier * 16 Poeiras de Glowstone`

Nota sobre o comportamento atual:

- O resultado atual é a **casca de um grimório vazio** do tier armazenado.

## Notas Sobre o Comportamento Atual

- Grimórios de Tier II+ viram um **Livro de Magia Esquecido** um tier abaixo quando chegam a `0` usos.
- Grimórios de Tier I atualmente se desfazem em `8 Poeiras de Glowstone` em vez de gerar um livro esquecido.
- O nível da mesa fica salvo na entidade do bloco, então mesas diferentes podem estar em níveis diferentes.
- A parte de leather wand, troca rápida com fragmento e operações modulares ainda está sendo consolidada como direção de design.

## Veja Também

- [Receitas de Criação](Crafting-Recipes-PT-BR)
- [Runas e Grimórios](Runes-and-Grimoires-PT-BR)
- [Varinhas e Conjuração](Wands-and-Casting-PT-BR)
