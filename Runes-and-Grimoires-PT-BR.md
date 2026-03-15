# Runas e Grimórios

No Ancestral Arcane, a magia passa por duas famílias principais de itens:

- **Runas**, que guardam o feitiço que será conjurado
- **Grimórios**, que guardam o padrão usado para inscrever a runa

## Como Ler Esta Página

- Tudo o que estiver descrito sem marcação especial representa o fluxo base que a wiki quer ensinar ao jogador.
- Sempre que uma regra ainda for alvo de balanceamento ou ainda não estiver fechada no código, isso será marcado com `✓`.
- As notas de **comportamento atual** aparecem separadas no fim das seções relevantes.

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

### 2.1 Reutilização e Decaimento das Runas

As runas podem ser reutilizadas, mas não são permanentes.

- Cada runa inscrita tem um número limitado de usos antes de decair `1` tier.
- A durabilidade base planejada acompanha o tier da runa.

| Tier da Runa | Usos planejados antes de decair |
|:---:|:---:|
| I | `3` |
| II | `6` |
| III | `9` |
| IV | `12` |
| V | `15` |

O desgaste por cast é definido pela diferença entre **tier da runa** e **tier da wand**:

- Se a wand estiver **2 ou mais tiers acima** da runa, o cast soma apenas `0.5` de desgaste.
- Se a wand estiver no **mesmo tier**, ou apenas `1` tier acima, o cast soma `1` de desgaste.
- Se a wand estiver **abaixo** do tier da runa, o cast soma `2` de desgaste.

Esse é o alvo de balanceamento para a próxima implementação.
✓ Esta regra final de durabilidade ainda nao esta no mod do jeito final, mas vou adicionar em breve.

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

Nota de comportamento atual:

- hoje a wiki já trata essas famílias como direção estável de upgrade, mas o balance fino ainda pode mudar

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
- Alvo planejado de usos:
  - Tier I = `3`
  - Tier II = `6`
  - Tier III = `9`
  - Tier IV = `12`
  - Tier V = `15`
- Cada inscrição de runa consome **1 uso**.
- Feitiços simples elementais começam no `Tier I`.
- Magias complexas começam no `Tier II`.
- Magias compostas, invocações e magias de retorno começam no `Tier III`.
- Se o feitiço estiver abaixo do tier mínimo dele, a inscrição deve falhar.

Leitura de balance:

- grimórios mais caros precisam render mais inscrições
- o custo alto dos tiers IV e V faz mais sentido com uma reserva maior de usos

✓ Essa regra final de usos e tier minimo por categoria ainda nao esta no mod do jeito final, mas vou adicionar em breve.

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

## Resumo de Estado

- **Já existe no fluxo atual:** runas brutas, runas vazias, grimórios vazios, inscrição básica e recuperação de grimório esquecido
- **Está em direção de design:** desgaste final por tier, usos finais dos grimórios e bloqueio por tier mínimo de magia

## Veja Também

- [Receitas de Criação (Crafting)](Crafting-Recipes-PT-BR)
- [Mesa de Forja Arcana](Arcane-Smithing-Table-PT-BR)
- [Varinhas e Conjuração](Wands-and-Casting-PT-BR)
