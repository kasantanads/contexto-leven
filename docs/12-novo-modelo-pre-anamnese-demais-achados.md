# Novo modelo de pré-anamnese: demais achados além da PA-07 (análise de 01/12/2026, NADA implementado)

Fonte: protótipo "Anamnese Leven atualizada, seção 09 dores" (HTML da usuária) comparado, pergunta por pergunta, com `preanamnesisV2.ts` e o banco do app (só leitura). A PA-07 já foi tratada (`docs/11-...`, no ar desde 01/12). Marcas: `[V]` verificado.

## 1. O que NÃO mudou [V, comparação programática dos campos]
PA-01 a PA-06, PA-08, PA-09 (condições), PA-16 a PA-27, PAR-Q (PQ-01 a PQ-09), IDADE e LGPD: texto das perguntas e opções **idênticos** ao app. Conversa presencial: **AP-01, AP-02, AP-03, AP-04, AP-05, AP-06, AP-07 e AP-09 idênticas**. Seções do roteiro iguais. A lista de objetivos da PA-06 (32) também.

## 2. O que mudou: bloco de dor, cirurgia e medicamento (PA-10 a PA-15)
| Pergunta | Hoje no app | Modelo novo |
|---|---|---|
| PA-10 dor, lesão ou limitação atual | Sim/Não | **Igual** |
| **PA-11** detalhe da dor | Um texto livre ("onde, há quanto tempo, se procurou profissional") | **Vários registros** ("+ Adicionar outra dor"). Cada registro: **região do corpo** (29 opções com lado: Cabeça, Pescoço, Ombro direito/esquerdo, …, Coluna cervical/torácica/lombar, …, Pé direito/esquerdo); **há quanto tempo** (Menos de 1 semana, 1 a 4 semanas, 1 a 3 meses, Mais de 3 meses); **intensidade de 0 a 10**; "faz acompanhamento com **fisioterapeuta**?" (Sim/Não); "com **médico**?" (Sim/Não). **Os cinco campos são obrigatórios** em cada registro; sem limite de registros |
| **PA-12** cirurgia | "alguma **lesão ou cirurgia** que ainda interfira…" | "alguma **cirurgia** que ainda interfira…" (lesão sai; fica só em PA-10/PA-11) |
| **PA-13** detalhe da cirurgia | Um bloco: qual, há quanto tempo (4 faixas), limita movimentos (S/N), procurou profissional (S/N) | **Vários registros** ("+ Adicionar outra cirurgia"): **qual** (texto), **quando** (texto livre, ex.: "há 2 anos / março de 2024"), **como está / limitações** (texto livre). Obrigatórios: qual e quando. **Saem** "limita movimentos" e "procurou profissional" |
| PA-14 medicamento contínuo | Sim/Não | **Igual** |
| **PA-15** detalhe do medicamento | Um par: nome + finalidade | **Vários registros** ("+ Adicionar outro medicamento"): nome (obrigatório) e finalidade (opcional) |

## 3. O que mudou: AP-08 "Saúde e segurança" na conversa presencial
| Ponto | Hoje no app (decisões de 24 e 25/11) | Modelo novo |
|---|---|---|
| Quando aparece | Dor, lesão, cirurgia, medicamento, condição ou "sim" no PAR-Q | **Sempre que a PA-10 foi respondida** (Sim **ou Não**): na prática, sempre |
| Campos | 8 perguntas em múltipla escolha (localização, quando ocorre, movimentos que pioram, impacto, situação, acompanhamento, orientações, documento do PAR-Q), basta um campo | **Sem essas perguntas.** Por dor informada (PA-10 = Sim): cartão só-leitura com o relato do aluno (região, tempo, intensidade, fisio, médico), perguntas sugeridas e um **texto livre obrigatório** "registre a conversa sobre esta dor". Só "Orientações ou restrições recebidas" continua, em texto livre, opcional |
| Confirmação | Não existe | **Novo:** se PA-10 = Não, pergunta "essa informação continua correta?" (Sim, está correto / Não, quero informar dor ou lesão); se escolher "Não", registro obrigatório (tipo, região, tempo, intensidade 0 a 10, contexto). Igual para cirurgia (PA-12 = Não): qual, quando, situação atual |
| Medicamento | Sem confirmação presencial | **Sem confirmação** também no modelo novo |
| Documento do PAR-Q | Caixas "Termo aceito" / "Atestado" | **Não aparece** |
| Conduta e liberação | **Removidas** (decisão de 24/11) | O protótipo ainda calcula "liberação" e "conduta" na aba do desenvolvedor, mas a tela do professor **não tem mais o seletor de conduta**: fica contraditório (o status sairia sempre "aguardando conduta") |

## 4. Falhas do próprio protótipo (para não herdar)
1. PA-11 diz "selecione **apenas uma região** por vez", mas a tela usa **caixas de seleção** (várias regiões).
2. O resumo do professor escreve "Dor/limitação: " + o conteúdo de PA-11, que agora é uma lista: sairia "[object Object]".
3. A tabela do desenvolvedor ainda descreve o AP-08 antigo ("localização, quando ocorre, impacto funcional, acompanhamento **e conduta**").
4. Sem limite de registros em dor, cirurgia e medicamento.

## 5. Conflitos com decisões já tomadas
- **AP-08 em múltipla escolha, obrigatório com qualquer campo, só com gatilho** (25/11) × AP-08 novo, em texto livre e sempre presente.
- **Conduta removida** (24/11) × lógica de liberação ainda presente no protótipo.
- **Escala de intensidade:** a usuária pediu antes que o Leven **não tivesse a tela de intensidade** (era da sessão de treino/AT, outro assunto); aqui a escala é de **dor** (0 a 10). Confirmar que é desejada.

## 6. O que a mudança toca no app
- **Regras compartilhadas** (`preanamnesisV2.ts`: campos, validação, `alerts`, `summary`) e validador do servidor → reimplantar `preanamnesis-public`.
- **Banco:** três funções gravam PA-11, PA-13 e PA-15 em `student_injuries`, `student_surgeries` e `student_medications` hoje com um registro só: `submit_trial_preanamnesis`, `submit_member_preanamnesis` e `review_preanamnesis_answers` [V, lidas em 01/12]. Precisam aceitar lista e continuar aceitando o formato antigo → migração (eu aplico pelo SQL direto, como na tabela de modelos).
- **IA:** `anamnesisAI.ts` (`clinicalPA`, linhas de saúde) e prompts do resumo; cartão do professor e editor de correção.
- **AP-08:** `PresentialAnswersForm`/`presentialHealth.ts` (o que fizemos em 25/11) e a trava `health_required` na função de salvar.
- **Respostas antigas** (texto livre em PA-11, bloco único em PA-13/PA-15) continuam legíveis, como na PA-07.

## 7. Plano sugerido (cada fase com ramo, testes, revisão e OK; PA-07 já concluída)
1. **Decidir** (seção 8).
2. **PA-10 a PA-15** em registros: regras puras + tela (dor com região, tempo, intensidade, fisio e médico; cirurgia; medicamento) + leitura do formato antigo + testes.
3. **Banco e funções:** migração das três funções (lista e formato antigo) + reimplantar `preanamnesis-public`.
4. **IA e telas do professor:** resumo, alertas, cartão, editor de correção; prompts.
5. **AP-08:** reconciliar com a decisão da seção 8 (item 3) e ajustar a trava `health_required`.
6. **Conferência** com pré-anamnese nova e antiga, e publicação coordenada (função + site, como na PA-07).

## 8. Decisões pendentes
1. **Adotar os registros repetíveis** em PA-11, PA-13 e PA-15 (e a mudança de texto da PA-12)? **Limite de registros** sugerido: 5 dores, 3 cirurgias, 10 medicamentos.
2. **Dor:** região **única por registro** (como o texto do protótipo diz) ou **várias** (como a tela faz)? A lista de 29 regiões substitui a de 14 do AP-08 atual?
3. **Escala de dor 0 a 10:** quer mesmo?
4. **PA-13:** aceitar a perda de "limita movimentos" e "procurou profissional"?
5. **AP-08, o ponto mais sensível** (recomendação: **manter as caixas que você pediu em 25/11** e **acrescentar** do modelo novo apenas a confirmação "essa informação continua correta?" para dor e cirurgia e o cartão do relato do aluno por dor): (A) adotar o AP-08 do protótipo no lugar do atual; (B) manter o atual e acrescentar as confirmações (recomendado); (C) outro desenho.
6. **Quando o AP-08 aparece:** sempre (como no protótipo) ou só com gatilho (como hoje)? E, se for sempre, o que fica obrigatório?
7. Conduta e liberação: **seguem removidas** (decisão de 24/11), certo?

## 9. Escopo da fase "bloco de saúde" (PA-10 a PA-15), definido em 01/12/2026
**Decidido pela usuária:** escolher primeiro as regiões e o **detalhe de cada dor abre sozinho**, **abaixo da lista**, numa seção "Detalhe de cada dor"; a lista de 29 regiões **agrupada por área do corpo** (só visual). Quatro perguntas obrigatórias por dor: tempo (lista suspensa), intensidade 0 a 10, fisioterapeuta (Sim/Não) e médico (Sim/Não). Sem os ajustes opcionais sugeridos. Uma região por registro.

**Grupos (29 regiões, opções iguais às do protótipo):** Cabeça e pescoço (Cabeça, Pescoço) · Coluna (cervical, torácica, lombar) · Membros superiores (ombro, braço, cotovelo, antebraço, punho, mão, cada um direito e esquerdo = 12) · Quadril e membros inferiores (quadril, coxa, joelho, perna, tornozelo, pé, cada um direito e esquerdo = 12).

**Suposições adotadas até a usuária vetar:** PA-12 pergunta só de cirurgia; PA-13 e PA-15 em registros repetíveis como no protótipo (cirurgia: qual, quando, como está; medicamento: nome e finalidade), limites sugeridos de 3 cirurgias e 10 medicamentos; AP-08 **fora** desta fase.

**Gravação no banco (proposta):** `student_injuries` uma linha por região (`region` = região; `notes` = tempo, intensidade, fisioterapeuta e médico); `student_surgeries` uma linha por cirurgia (`description` = qual; `notes` = quando e como está); `student_medications` uma linha por medicamento (`description` = nome; `notes` = finalidade). Formato antigo continua aceito.

## 10. AP-08 entra na fase (decisão de 01/12/2026) — estrutura, NADA implementado
**Pedido da usuária:** incluir o AP-08. Na seção "Saúde e segurança" deve haver uma **confirmação obrigatória do professor mesmo quando o aluno marcou "Não"**: o professor **refaz a pergunta ao aluno** na conversa presencial.

**Desenho proposto (recomendado; baseado no protótipo, mantendo as caixas de 25/11):**
1. **O AP-08 passa a aparecer sempre**, não só com gatilho (senão não haveria onde confirmar o "Não").
2. **Cinco confirmações**, uma por tema, cada uma só aparece quando a resposta online foi "Não": dor ou lesão (PA-10), cirurgia (PA-12), medicamento (PA-14), condição clínica (PA-09 "Nenhuma") e PAR-Q (todas "Não"). Texto: "Na pré-anamnese você informou que não ___. Essa informação continua correta?" com **Sim, está correto** / **Não, quero informar ___**.
3. Se o aluno **mudar a resposta**, abre o registro daquele tema (dor: tipo, regiões agrupadas, tempo, intensidade 0–10, contexto; cirurgia: qual, quando, como está; medicamento: nome e finalidade; condição: qual e situação), tudo obrigatório. **A resposta online não é alterada**; o relato fica só no AP-08, identificado como "informado presencialmente".
4. Se o aluno marcou **Sim**, vale o que já existe (caixas do AP-08) mais, **por dor**, um campo de registro do professor com sugestão de condução (como no protótipo). Sem confirmação extra.
5. **Obrigatório ao salvar** (tela e servidor): todas as confirmações aplicáveis respondidas e os registros abertos completos. Substitui a regra de 25/11 "basta um campo". Versões já salvas continuam sem cobrança.
6. **Conduta/liberação continuam fora** (decisão de 24/11).
7. Resumo, alertas e IA passam a carregar a confirmação e o relato presencial, destacando divergência entre o online e o presencial.
8. Servidor: `save_presential_anamnesis` passa a exigir as confirmações aplicáveis (erro `health_required`), calculadas pelas respostas online da versão.

### 10.1 Ajustes da usuária (01/12/2026)
- **Item 4 muda:** a confirmação também vale quando o aluno marcou **Sim**. O professor refaz a pergunta ("você informou que tem ___; continua correto?"): **Sim, está correto** / **Não, quero corrigir**; se corrigir, abre o registro do tema. Em Sim, os registros por dor com a sugestão de condução continuam.
- **Escopo da obrigatoriedade:** a confirmação obrigatória existe **somente na seção Saúde e segurança (AP-08)**. As demais perguntas da conversa presencial (AP-01 a AP-07 e AP-09) não ganham confirmação nem obrigatoriedade nova.
- Resultado: nos 5 temas, a confirmação é sempre obrigatória, seja o online Sim ou Não.
