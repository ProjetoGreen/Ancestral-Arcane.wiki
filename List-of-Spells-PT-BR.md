# Lista de Feitiços

Esta página descreve o **comportamento atual do código** para o sistema de feitiços.

Nota importante:

- A implementação atual **não** impõe tier mínimo por feitiço.
- O feitiço usa o tier do grimório escolhido na inscrição, e esse valor vira o nível salvo na runa.

## Feitiços Atuais Ligados a Pergaminhos

- **Fogo:** Alveja uma entidade em até `12 blocos` para causar dano de fogo igual a `nível * 2 * powerMultiplier` e adicionar `nível * 40` ticks de fogo. Se o alvo for um bloco, o feitiço coloca fogo no bloco adjacente.
- **Fogo Aliado:** Concede **Resistência ao Fogo** ao conjurador por `nível * 30 segundos`.
- **Tempestade:** Alveja uma entidade em até `12 blocos` para causar dano mágico igual a `nível * 2 * powerMultiplier`. A partir do nível `3`, também invoca um raio se o alvo estiver exposto ao céu. No nível `3`, esse raio é apenas visual; do nível `4` em diante, ele atinge de verdade.
- **Gelo:** Alveja uma entidade em até `12 blocos`, causa dano de congelamento, adiciona `nível * 60` ticks de congelamento e aplica **Lentidão** por `nível * 3 segundos` com amplificador `nível - 1`.
- **Caminhante da Geada:** Atualmente é um placeholder. A conjuração retorna sucesso, mas ainda não aplica efeito no mundo. ✓ Ainda nao esta no mod do jeito final, mas vou adicionar em breve.
- **Cura:** Recupera `nível * 2 * powerMultiplier` de vida do conjurador.
- **Reparação:** Repara a primeira peça de armadura danificada encontrada no conjurador em `nível * 100 * powerMultiplier` de durabilidade.
- **Estabilização:** Concede **Resistência** ao conjurador por `nível * 10 segundos`.
- **Purificação:** Remove todos os efeitos de status do conjurador.
- **Respiração:** Concede **Respiração Aquática** ao conjurador por `nível * 30 segundos`.
- **Fertilização:** Alveja um bloco em até `6 blocos`, consome `1 Bone Meal` do inventário do jogador e aplica o efeito de crescimento do bonemeal.
- **Luz:** Concede **Visão Noturna** ao conjurador por `nível * 30 segundos`.
- **Quebrador:** Quebra o bloco alvo em até `6 blocos`, desde que ele seja um bloco normalmente quebrável, e solta o loot dele.
- **Proteção:** Concede **Absorção** ao conjurador por `nível * 30 segundos`, com amplificador `nível - 1`.
- **Ligação de Pedra:** Converte o bloco de **lava** alvejado em até `12 blocos` em **Obsidiana**.
- **Alcance:** Teleporta o conjurador para o ponto atingido pela mira em até `20 blocos`, aterrissando `1 bloco` acima do local acertado.
- **Silêncio:** Aplica **Fraqueza** a uma entidade viva em até `12 blocos` por `nível * 10 segundos`, com amplificador `nível - 1`.

## Tipos de Feitiço Internos Ainda Não Expostos por Pergaminhos

O código também já possui tipos de feitiço para:

- **Heartstone**
- **Wolves**

Eles existem no executor de feitiços, mas ainda não fazem parte do fluxo normal de pergaminhos e grimórios documentado nesta wiki.
