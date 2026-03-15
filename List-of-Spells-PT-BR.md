# Lista de Feitiços

Esta página registra a **direção de design** dos feitiços do mod.
Quando o código atual ainda estiver atrás dessa visão, isso será marcado explicitamente.

## Estrutura das Magias

Antes de listar feitiço por feitiço, a progressão mágica fica dividida assim:

- **Elementais simples:** disponíveis desde o `Tier I`
- **Magias complexas:** disponíveis a partir do `Tier II`
- **Magias compostas:** disponíveis a partir do `Tier III`
- **Invocações:** disponíveis a partir do `Tier III`
- **Magias de retorno:** disponíveis a partir do `Tier III` e exigem **carga total**

Regras gerais planejadas:

- Feitiços abaixo do tier mínimo **não podem** ser inscritos em grimórios nem em runas.
- Feitiços de retorno podem ser usados no próprio conjurador se o cast completar por timeout.
- Feitiços mais avançados devem mudar de comportamento por tier, e não apenas ganhar números maiores.

✓ O código atual ainda nao aplica todas essas restricoes e progressões finais, mas vou adicionar em breve.

## 1. Elementais Simples

### Fogo
**Tier mínimo:** `I`

- `I`: um golpe ígneo simples, equivalente a um ataque leve, e ateia fogo por pouco tempo
- `II`: o fogo pega melhor e pode atingir um segundo pulso de queimadura
- `III`: impacto mais forte, com incêndio mais estável no alvo ou no bloco
- `IV`: ignição forte, capaz de espalhar fogo residual com mais consistência
- `V`: explosão ígnea refinada, com fogo residual mais agressivo

### Tempestade
**Tier mínimo:** `I`

- `I`: um choque fraco, comparável ao ataque de uma espada de pedra
- `II`: dois choques, comparáveis a uma espada de ferro, com chance `X%` de dano extra conforme a wand
- `III`: um choque mais forte, comparável a um crítico de espada de ferro, com `2 * X%` de dano extra
- `IV`: se o céu estiver aberto, um raio cai no alvo; também pode deixar choques residuais moderados
- `V`: `1 a 3` raios podem cair, e efeitos residuais de fraqueza e choque passam a persistir

### Gelo
**Tier mínimo:** `I`

- `I`: choque gelado leve e pequeno acúmulo de congelamento
- `II`: congelamento mais longo e lentidão visível
- `III`: impacto gelado forte, com lentidão mais confiável
- `IV`: forte congelamento, com controle de movimento mais duro
- `V`: congelamento severo, com resíduos de lentidão e controle prolongado

### Caminhante da Geada
**Tier mínimo:** `II`

- `II`: começa a permitir travessia curta sobre água
- `III`: área congelada maior e mais estável
- `IV`: congelamento mais rápido sob os pés do conjurador
- `V`: travessia refinada, com maior consistência e menos falhas

✓ Ainda nao esta no mod do jeito final, mas vou adicionar em breve.

## 2. Magias Complexas

### Fogo Aliado
**Tier mínimo:** `II`

- `II`: resistência básica ao fogo
- `III`: duração melhor e resposta mais estável
- `IV`: proteção alta contra fogo e lava por mais tempo
- `V`: resistência prolongada, pensada para exploração agressiva

### Cura
**Tier mínimo:** `II`

- `II`: cura curta e imediata
- `III`: cura média com melhor aproveitamento da canalização
- `IV`: cura forte, útil em combate
- `V`: cura máxima entre os feitiços simples de vida

### Reparação
**Tier mínimo:** `II`

- `II`: recupera pouco de uma peça danificada
- `III`: reparo moderado
- `IV`: reparo forte em equipamento importante
- `V`: reparo pesado, eficiente para armaduras e peças caras

### Estabilização
**Tier mínimo:** `II`

- `II`: resistência curta
- `III`: resistência mais longa
- `IV`: mitigação mais robusta
- `V`: estabilidade máxima entre os feitiços defensivos básicos

### Purificação
**Tier mínimo:** `II`

- `II`: remove efeitos simples
- `III`: limpeza mais confiável em combate
- `IV`: purificação forte, pensada para status negativos mais pesados
- `V`: limpeza completa e rápida

### Respiração
**Tier mínimo:** `II`

- `II`: respiração aquática por pouco tempo
- `III`: exploração aquática real
- `IV`: duração confortável para combate ou coleta
- `V`: respiração longa, pensada para travessia completa

### Fertilização
**Tier mínimo:** `II`

- `II`: um uso simples de crescimento
- `III`: crescimento mais eficiente
- `IV`: fertilização estável em área pequena
- `V`: uso agrícola avançado, com maior consistência

### Luz
**Tier mínimo:** `II`

- `II`: visão reforçada em baixa luz
- `III`: visão estável por mais tempo
- `IV`: longa duração
- `V`: versão refinada para exploração extensa

### Proteção
**Tier mínimo:** `II`

- `II`: absorção leve
- `III`: escudo moderado
- `IV`: absorção forte para confronto direto
- `V`: barreira curta, mas poderosa

### Silêncio
**Tier mínimo:** `II`

- `II`: enfraquecimento leve
- `III`: penalidade mais sentida no alvo
- `IV`: fraqueza forte e mais duradoura
- `V`: efeito residual de supressão, pensado para controle

## 3. Magias Compostas

### Quebrador
**Tier mínimo:** `III`

- `III`: quebra blocos comuns de forma direta
- `IV`: melhora a confiabilidade e o alcance de uso
- `V`: torna-se a principal via mágica de mineração pontual

### Ligação de Pedra
**Tier mínimo:** `III`

- `III`: estabiliza lava em obsidiana
- `IV`: uso mais seguro e rápido em ambiente hostil
- `V`: controle geológico refinado, com melhor resposta em campo

### Alcance
**Tier mínimo:** `III`

- `III`: teleporte curto até o ponto mirado
- `IV`: alcance mais seguro e estável
- `V`: deslocamento refinado, com melhor precisão

## 4. Invocações

### Invocar Lobos
**Tier mínimo:** `III`

- `III`: invoca `3` lobos por `3 minutos`
- `IV`: invoca `4` lobos por `4 minutos`
- `V`: invoca `5` lobos por `5 minutos`

Custo planejado:

- normalmente consome `1` carga por lobo invocado
- se o jogador estiver com **carne de vaca crua** na mão, consome apenas `1` carga total, independente do tier

✓ Ainda nao esta integrada ao fluxo normal de pergaminhos e grimorios, mas vou adicionar em breve.

## 5. Magias de Retorno

### Heartstone
**Tier mínimo:** `III`
**Exige:** **carga total**

- `III`: retorna o conjurador para um ponto vinculado
- `IV`: retorno mais seguro e mais consistente
- `V`: retorno refinado, pensado para uso tático real

Regras especiais planejadas:

- pode ser usado no próprio conjurador se o cast completar totalmente
- consome apenas `0.5` de desgaste, independente do tier
- existe para funcionar como meio de transporte arcano, e por isso foge do custo normal de outras magias

✓ Ainda nao esta integrada ao fluxo normal de pergaminhos e grimorios, mas vou adicionar em breve.

## Estado Atual do Código

Hoje o código ainda está mais simples que essa visão:

- não impõe todos os tiers mínimos por categoria
- ainda trata vários feitiços de modo mais linear
- `Heartstone` e `Wolves` existem internamente, mas ainda não estão expostos do jeito final
- `Frost Walker` ainda está como placeholder
