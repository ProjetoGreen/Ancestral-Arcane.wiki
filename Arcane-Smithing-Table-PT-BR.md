# Mesa de Forja Arcana

A **Mesa de Forja Arcana** é a estação central do Ancestral Arcane. Ela começa no **nível 1 da mesa** e concentra a inscrição de grimórios, a inscrição de runas, os upgrades de runa, o vínculo com varinhas, a remoção de runas de varinhas, a recuperação de livros esquecidos e as futuras interações com varinhas modulares.

## Interface

![Exemplo da interface da Mesa de Forja Arcana](imgs/gui/arcane_table_gui_exemple.png)

A imagem abaixo mostra a leitura planejada dos slots da mesa.

A mesa utiliza:

- **Entrada 1:** item base
- **Entrada 2:** item secundário
- **Entrada 3:** material, catalisador ou reagente
- **Saída 4:** resultado da operação ou confirmação de upgrade
- **Upgrades 5, 6 e 7:** itens que expandem a capacidade da mesa para operações mais avançadas

Leitura rápida:

- `1 / 2 / 3` = slots principais de entrada
- `4` = slot de saída
- `5 / 6 / 7` = slots de upgrade estrutural da mesa

## Upgrades da Mesa

Cada mesa colocada no mundo guarda o próprio nível, de **1 a 5**.

- **Nível 1 -> 2:** `2 Fragmentos de Ametista + 4 Lingotes de Cobre`
- **Nível 2 -> 3:** `2 Fragmentos de Eco + 4 Lingotes de Ferro`
- **Nível 3 -> 4:** `1 Flor do Coro + 4 Lingotes de Ouro`
- **Nível 4 -> 5:** `2 Sucatas de Netherita + 2 Fragmentos de Eco`

Quando a combinação é válida, o slot de saída mostra um item de confirmação. Ao retirá-lo, o upgrade é aplicado.

Os upgrades instalados nesses slots servem para liberar operações mais complexas, tiers mais altos e futuras interações com varinhas avançadas.

Itens instalados nos slots de upgrade desbloqueiam operações de maior complexidade, tiers mais altos e interações avançadas com varinhas.

Slots `5 / 6 / 7`:

- desbloqueiam operações de mesa de tier superior
- suportam manipulação avançada de varinhas
- atuam como capacidade estrutural, não como entrada principal da receita

## Operações Suportadas

### 1. Pergaminho -> Grimório de Feitiço

Coloque um **Grimório Vazio** e um **Pergaminho** nos dois primeiros slots.

- O grimório resultante mantém o tier do grimório vazio usado.
- Um grimório de feitiço novo começa com os usos definidos pelo tier dele.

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

### 6. Operações com Varinha de Couro

As varinhas com empunhadura de couro passam a ser tratadas como varinhas modulares.

#### Varinha de couro normal

- a troca de runa continua centralizada na mesa
- a mesa é o lugar seguro para remover a runa atual e inserir outra
- isso diferencia a varinha de couro da varinha comum, que continua mais rígida

Fluxo básico:

- **Entrada 1:** varinha de couro
- **Entrada 2:** runa inscrita nova, se houver troca
- **Saída 4:** varinha atualizada

#### Varinha de couro com Fragmento de Todo Conhecimento

- o `Fragmento de Todo Conhecimento` transforma a varinha em uma variante de troca rápida
- depois desse upgrade, a troca de runa deixa de depender exclusivamente da mesa
- a mesa ainda continua sendo a estação de preparo e upgrade dessa varinha

Fluxo de upgrade planejado:

- **Entrada 1:** varinha de couro
- **Entrada 2:** `Fragmento de Todo Conhecimento`
- **Saída 4:** varinha de couro com troca rápida

### 7. Operações avançadas com varinhas modulares

Esta é a camada onde a mesa gerencia variantes sofisticadas de varinhas:

- uma varinha comum mantém apenas uma runa
- uma varinha de couro ganha manutenção arcana prática
- a versão com o `Fragmento de Todo Conhecimento` permite a troca de runas fora da mesa
- os slots `5 / 6 / 7` da mesa servem de suporte para essas operações mais raras
- a varinha modular avançada pode receber até `3` **Grimórios Vazios Tier V**
- cada grimório encaixado representa um slot interno de runa
- o resultado final é uma varinha com até `3` runas equipadas, mas apenas `1` ativa por vez

Neste ponto, a mesa deixa de ser apenas uma bancada de conversão e se torna uma estação de configuração arcana.

### 8. Recuperar um Livro de Magia Esquecido

Coloque um **Livro de Magia Esquecido** na Entrada 1 e **Poeira de Glowstone** na Entrada 3.

- Tier I custa `8 Poeiras de Glowstone`
- Tier II+ custa `tier * 16 Poeiras de Glowstone`

Nota sobre o comportamento atual:

- O resultado atual é a **casca de um grimório vazio** do tier armazenado.

## Notas Sobre o Comportamento Atual

- Grimórios de Tier II+ degradam para um **Livro de Magia Esquecido** um tier abaixo quando chegam a `0` usos.
- Grimórios de Tier I quebram em `8 Glowstone Dust`.
- O nível da mesa é salvo na entidade de bloco, então mesas diferentes podem estar em níveis diferentes.

## Veja Também

- [Receitas de Criação](Crafting-Recipes-PT-BR)
- [Runas e Grimórios](Runes-and-Grimoires-PT-BR)
- [Varinhas e Conjuração](Wands-and-Casting-PT-BR)
