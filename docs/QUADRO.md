# Quadro de tarefas

Regra: escreva seu nome em **Dono** antes de começar. Um dono por tarefa. Status: `a fazer`, `em andamento`, `aguardando decisão`, `feito`.
Atualizado em 23/10/2026. **Antes de enviar algo ao Lovable, conferir `list_edits`** (houve edições de outra pessoa em 22 e 23/10 sem registro no diário).

## Já feito
| # | Tarefa | Status | Notas |
|---|---|---|---|
| 1 | Entender a AT e o EVO (4 unidades, só leitura) | feito | 16/10. `02-evo-api.md` |
| 2 | Presença do EVO no Leven (A1) | feito no código | 22/10, commit `22eed9a`: presença finalizada vira `done`, falta `absent`, justificada `canceled`. **Falta:** nova sincronização do histórico e decidir o que fazer com os 1.743 eventos críticos antigos |
| 3 | Agenda completa: aulas só com justificada (A15) e agregadores inativos (A16) | feito no código | 23/10. **Falta:** nova sincronização e conferência com dados |
| 4 | AT de outubro: colunas, função `evo-sync-prospects`, botão, aba "Aulas teste", selo na Agenda, ficha de prospect | feito | 22/10; carga de teste: 69 prospects e 32 sessões (UCB 14, UMI 5, UMP 6, UP 7) |
| 5 | Chave de pessoa (`person_key`), parte "agora" | feito | 23/10: coluna, cálculo, gravação só em linha nova, aviso na ficha, contagem da rede. A corrigir já feito: A17 |

## Em aberto
| # | Tarefa | Status | Notas |
|---|---|---|---|
| 6 | Conclusão automática da sessão (nasce agendada, conclui no fim da aula) | aguardando decisão | `06-fase-1-especificacao.md`. Decidir: tolerância, eventos de jornada, carga do histórico (1.438 sessões passadas ainda `scheduled`), AT na mesma regra |
| 7 | Captura do primeiro contato (prospect, agregador, membro) | aguardando decisão | Desenho em `06`. Decidir: importar todo inativo novo, ignorar bloqueios, Cortesia como AT, consultor, fundir duplicatas |
| 8 | Conversão da AT / fechamento do plano | a fazer | Captura por contrato novo (`membershipStartDateStart`) + ligação por CPF, telefone, e-mail; só 3 de 6 prospects recentes têm CPF |
| 9 | Cortesia com pessoa real conta como AT? | aguardando decisão | Medição mínima em uma unidade ainda não feita; janela de cadastro de set e out deixa AT de prospects antigos de fora |
| 10 | Carga: `person_key`, `first_contact_at`, `registered_at`, telefone (do `evo_data`, sem chamar o EVO), regra de conflito, clínicos entre unidades, lista da rede por pessoa | aguardando decisão | Combinado: sem carga por enquanto |
| 11 | Webhooks do EVO (`EndedSessionActivity`, `Entries`, `CreateMember`, reservas) | aguardando decisão | Documentação lida em 22/10; nenhum cadastrado; cadastrar é escrita sensível: decisão em `05-decisoes.md` |
| 12 | Sincronização automática por consulta periódica (agenda do dia, prospects, membros novos, entradas) | a fazer | Substitui o botão; 40 req/min por chave compartilhada entre as duas pessoas |
| 13 | Lista de ativos (A2, D17): desativar quem saiu | a fazer | Pré-requisito de dashboards confiáveis |

## Etapas do desenho ainda sem desenho técnico
| # | Tarefa | Status | Notas |
|---|---|---|---|
| 14 | Aula experimental: pré-anamnese, anamnese, finalizar AT, resumo do aluno para o Coordenador | a fazer | Anamnese existe (versões, resumo por IA, PDF) mas está vazia (0 registros); hoje AT é só leitura na Agenda |
| 15 | Aula: nota de intensidade ao finalizar | a fazer | Não existe; existe RPE por exercício |
| 16 | Régua de contato automática, por pessoa, a partir da 1ª aula ou do início do plano | a fazer | Hoje: inscrição manual contada de "hoje"; definir "Leven Performance" |
| 17 | Novo ciclo de treino: resumo de resultados e renovação guiada | a fazer | |
| 18 | 1º contato no RD Station: entra no sistema ou fica fora? | aguardando decisão | O "primeiro contato" que o Leven captura é o cadastro no EVO, não o do RD Station |

## Higiene
| # | Tarefa | Status | Notas |
|---|---|---|---|
| 19 | Funções sem autenticação (`evaluate-rules`, `gamify-calculate`) e triggers (A11, A12) | a fazer | |
| 20 | Gerar nova chave do EVO (a primeira foi colada no chat) | a fazer | |
| 21 | Publicar os documentos no GitHub (commit e push das alterações locais) | a fazer | docs 02 a 06, DIARIO, QUADRO, `evo-mcp` (máscara), `docs/n8n`, rascunhos `lovable-msg-*` |
| 22 | Segunda pessoa aceitar o convite do GitHub e configurar o próprio `evo-mcp/.env` | a fazer | Combinar quem edita o Lovable e quando |

## LGPD da pré-anamnese (plano em `docs/13-lgpd-consentimento-saude-plano.md`; divisão PROPOSTA em 08/12/2026, confirmar com as duas pessoas)
Regras do trabalho em dupla: **um dono por tarefa**; ramo próprio por tarefa (`feat/lgpd-...`); **faixa de migrações separada** para não repetir número (Fernando `0057` a `0059`, Kasan `0060` a `0064`; o `0053` já existe duas vezes); **uma reimplantação de função de cada vez**, avisando no diário antes (créditos do Lovable perto de 1); `CHANGELOG.md` no mesmo commit e fusão com `git merge origin/main` antes de enviar (o arquivo é o que mais conflita).

| # | Tarefa | Dono (proposto) | Status | Notas |
|---|---|---|---|---|
| 23 | **1a** Dados de privacidade e da empresa por unidade (`unit_privacy_settings`, `units.legal_name/cnpj`) | Fernando | feito | PRs #27 a #29, migrações 0055 e 0056 aplicadas; **falta preencher as 4 unidades** (hoje vazias) |
| 24 | **1b** Página pública do Aviso de Privacidade (lê `units` + `unit_privacy_settings`; só publica com e-mail do DPO, prazos, razão social, CNPJ e endereço) | Fernando | a fazer | Precisa de leitura pública mínima (função ou visão segura); decisão 6 (onde publicar) |
| 25 | **2** Consentimento de saúde no formulário (tela antes do PAR-Q, aceite/recusa, menor de 18, colunas, RPCs, IA e cartão do professor) | Kasan (+ Claude) | feito (código no `main`, migração `0060` aplicada, `preanamnesis-public` reimplantada em 08/12) | **Falta confirmar a publicação do site** e testar com o aluno de teste. Decisões 1 a 3 seguem provisórias (PAR-Q fica na recusa; 1ª caixa vira ciência; revogar só oculta) |
| 26 | Link público do professor (modo teste, **ligado em produção**): limitar o que mostra (sem saúde) ou desligar | Fernando (autor dos PRs #25/#26) | aguardando decisão | Decisão 9; mexe em `trialLinkView.ts` e `preanamnesis-public`: combinar a ordem com a tarefa 25 |
| 27 | **3** Mensagens de WhatsApp: convite novo com `{{link_aviso}}` e "8 a 10 minutos"; confirmação depois do envio | Fernando | a fazer | Depende de 24; mexe em `anamnesis-dispatch` |
| 28 | **4** Revogação do consentimento (histórico, cartão na ficha, ocultação nas telas, IA, PDF e link do professor) | Kasan (+ Claude) | feito (código no `main`, migração `0061` aplicada, `preanamnesis-public` reimplantada em 08/12) | Só oculta; **eliminação** fica para a etapa 5. Falta confirmar a publicação do site e testar a revogação com o aluno de teste |
| 29 | **5** Retenção (rotina agendada, **só relatório** no início; eliminar só com decisão registrada) | a definir | a fazer | Depende dos prazos preenchidos e da decisão 4 |
| 30 | Revisão jurídica dos textos (DPO/advogado) | a usuária | a fazer | Antes de publicar qualquer texto do aviso e do consentimento |
| 31 | **Webhook de aula teste nova** (PRs #33/#34 do Fernando) envia nome, e-mail, telefone, nascimento e IDs do EVO de cada prospect (sem CPF e sem saúde) | Fernando | conferido em 10/12 | **Destino conferido no banco: `painel.academialeven.com.br`** (webhook "Painel Leven – snapshots de aulas experimentais", 1 ativo, 3 entregas enviadas): é **sistema próprio da Leven**, não terceiro. Falta só citar o painel no Aviso (finalidade e quem acessa) e fazer a retenção/eliminação alcançar `webhook_deliveries` e o próprio painel |
| 32 | Numeração de migrações | todos | atenção | `0062` a `0066` já foram usadas pelo Fernando (EVO e webhooks); a faixa "0060 a 0064" proposta para mim está vencida. **Próxima livre: `0067`**; combinar faixa nova antes de criar |
| 33 | Acesso do Claude ao projeto no Lovable | usuária | **resolvido em 10/12** | O projeto passou para o workspace **"Leven"** (`3402dc924f378f1a71ab`, plano pro, sincronizado no `20ecb12`); acesso restaurado e banco conferido. **Atenção:** o projeto muda de workspace com frequência; a cada mudança o acesso some até reconectar |

