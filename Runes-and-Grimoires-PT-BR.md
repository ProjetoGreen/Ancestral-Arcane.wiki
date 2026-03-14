# Runas e Grimórios

No Ancestral Arcane, a magia passa por duas famílias principais de itens:

- **Runas**, que guardam o feitiço que será conjurado
- **Grimórios**, que guardam o padrão usado para inscrever a runa

## Progressão das Runas

### 1. Runas Brutas

As **Runas Brutas** são o primeiro estágio da fabricação. Elas existem do **Tier I ao Tier V**.

- São criadas na Bancada de Trabalho comum.
- Precisam ser cozidas numa **Alta Fornalha**.
- O resultado é uma **Runa Vazia** do mesmo tier.

### 2. Runas Vazias

As **Runas Vazias** são as pedras em branco usadas na Mesa de Forja Arcana.

- Uma Runa Vazia pode ser inscrita com qualquer grimório de feitiço.
- O tier da runa precisa ser **maior ou igual** ao tier do grimório.
- Uma runa recém-inscrita começa com `nível * 10` cargas.

### 3. Runas Aprimoradas

Antes da inscrição, uma Runa Vazia pode receber upgrade na Mesa de Forja Arcana.

Materiais suportados:

- `Blaze Powder`
- `Quartzo`
- `Lágrima de Ghast`

Regras dos upgrades:

- Apenas runas vazias e não-brutas podem ser aprimoradas.
- Uma runa só pode manter **uma família de upgrade** por vez.
- O nível do upgrade é limitado por `min(3, tier da runa)`.

Os bônus de cast time atualmente ligados aos upgrades são:

- Upgrades `blaze` reduzem o tempo de conjuração de **Fogo** em `10%`, `20%` ou `30%`
- Upgrades `quartz` reduzem o tempo de conjuração de **Tempestade** em `10%`, `20%` ou `30%`
- Upgrades `tear` reduzem o tempo de conjuração de **Reparação** em `10%`, `20%` ou `30%`

## Progressão dos Grimórios

### 1. Grimórios Vazios

Os **Grimórios Vazios** existem do **Tier I ao Tier V**.

- O tier é definido no crafting.
- Esse mesmo tier é mantido quando o grimório vira um grimório de feitiço.

### 2. Grimórios de Feitiço

Para criar um grimório de feitiço, combine:

- um **Grimório Vazio**
- um **Pergaminho**

Isso é feito na **Mesa de Forja Arcana**.

Regras dos grimórios de feitiço:

- O grimório resultante mantém o tier do grimório vazio usado.
- Um grimório novo começa com `tier * 2` usos.
- Cada inscrição de runa consome **1 uso**.

### 3. Livros de Magia Esquecidos

Quando um grimório de feitiço chega a `0` usos, o comportamento atual do código é este:

- **Grimórios de Tier II+** viram um **Livro de Magia Esquecido** um tier abaixo
- **Grimórios de Tier I** atualmente se desfazem em `8 Poeiras de Glowstone`

Livros esquecidos podem ser processados na Mesa de Forja Arcana com Poeira de Glowstone:

- Tier I custa `8 Poeiras de Glowstone`
- Tier II+ custa `tier * 16 Poeiras de Glowstone`

Nota sobre a implementação atual:

- A recuperação devolve a **casca de um grimório vazio** do tier armazenado

## Fluxo Recomendado

1. Crie uma **Runa Bruta**
2. Cozinhe-a até virar uma **Runa Vazia**
3. Crie um **Grimório Vazio**
4. Use a Mesa de Forja Arcana para transformar **Pergaminho + Grimório Vazio** em **Grimório de Feitiço**
5. Use a mesa novamente para transformar **Grimório de Feitiço + Runa Vazia** em **Runa Inscrita**
6. Vincule a runa inscrita a uma varinha

## Veja Também

- [Receitas de Criação (Crafting)](Crafting-Recipes-PT-BR)
- [Mesa de Forja Arcana](Arcane-Smithing-Table-PT-BR)
- [Varinhas e Conjuração](Wands-and-Casting-PT-BR)
