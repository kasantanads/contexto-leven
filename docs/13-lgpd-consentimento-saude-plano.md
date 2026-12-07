# Plano: Aviso de Privacidade, consentimento de saúde e mensagens da pré-anamnese (LGPD)

Estado: **plano de 07/12/2026, NADA implementado.** Fonte: documento "Leven - Textos Base - Pré-Anamnese LGPD" da usuária (cópia em `docs/13-anexo-textos-base-lgpd.md`) e leitura do `main` do app (`6c4b5ee`). Sem dados pessoais. **Os textos jurídicos precisam de revisão do encarregado (DPO) ou de advogado antes de publicar; eu implemento o que está no documento, não valido o conteúdo legal.**

## 1. O que o documento pede (7 peças)
| # | Peça | Onde entra |
|---|---|---|
| 1 | Mensagem 1: convite por WhatsApp com aviso de coleta, link do Aviso de Privacidade e link do formulário | Modelo de WhatsApp (prospect, convite) |
| 2 | Aviso de Privacidade (controladora, dados coletados, bases legais, acesso, operadora, retenção, direitos, DPO, menores) | Página pública própria |
| 3 | Tela de consentimento de dado de saúde, **antes** das perguntas de saúde: título, corpo, aceite (nunca pré-marcado) e **recusa** ("Prefiro não informar dados de saúde agora") | Formulário público |
| 4 | Mensagem de confirmação depois do envio (data, horário, unidade) | WhatsApp, novo tipo de mensagem |
| 5 | Roteiro de revogação do consentimento (recepção) | Ficha do aluno + texto de apoio |
| 6 | Texto para responsável legal de menor de 18 anos | Tela de consentimento |
| 7 | Checklist de campos pendentes (razão social, CNPJ, endereço, links, fornecedor de WhatsApp, prazos de retenção, DPO, canal de revogação) | Configurações |

Regras de comportamento que o documento fixa: aceite nunca pré-marcado; **recusar nunca bloqueia o agendamento nem a aula**; com recusa aparece ao professor o indicador interno "dado de saúde não informado" e a aula é conduzida de forma mais conservadora; dado de saúde só para o professor responsável e a coordenação técnica; dado comum com base em procedimento preliminar (Art. 7º, V) e dado de saúde com consentimento específico (Art. 11, I).

## 2. Como está hoje [V, leitura do código em 07/12/2026]
- **Consentimento único e amplo** na primeira tela ("dados"): "Autorizo a Leven a usar minhas respostas, incluindo informações de saúde, para planejar e acompanhar meus treinos." (`LGPD`, versão `lgpd/modelo-2026-10`). É obrigatório para enviar (as RPCs recusam sem ele) e grava `lgpd_accepted_at`.
- A IA só roda com `lgpd_accepted_at` preenchido (`canGenerateAnamnesisAI`).
- Telas de saúde na ordem: PAR-Q (15 a 69 anos), documento da idade (menor de 15 ou 70+), termo de responsabilidade (PAR-Q com "sim"), condições (PA-09), dor, cirurgia e medicamento (PA-10 a PA-15). **A numeração do documento (PA-12 a PA-18) é a da planilha de especificação e não bate com a do app**; a tela de consentimento entra antes do PAR-Q, que é a primeira tela de saúde.
- Menor de 15: pede autorização por escrito do responsável na matrícula; **não há** consentimento por responsável para menor de 18.
- WhatsApp: há modelos de texto por público e tipo (convite, reenvio, lembrete) com variáveis `{{primeiro_nome}}`, `{{link}}`, `{{prazo}}`, `{{unidade}}`; o disparo de teste (`anamnesis-dispatch`, instância Evolution) já lê o modelo do prospect. **Não existe** variável de link do aviso, mensagem de confirmação depois do envio, página de privacidade, dados da empresa em configuração, revogação nem rotina de retenção.
- O texto atual do convite não cita 8 a 10 minutos nem o aviso de privacidade.

## 3. Lacunas e decisões de desenho
| Tema | Proposta | Observação |
|---|---|---|
| Consentimento geral da 1ª tela | Troca o aceite amplo por **ciência do Aviso de Privacidade** (texto curto + link, sem caixa de aceite), já que o dado comum usa base de procedimento preliminar | **Decisão jurídica:** manter também um aceite geral? |
| Consentimento de saúde | **Nova tela antes do PAR-Q**, com as opções "Li e autorizo…" (caixa) e "Prefiro não informar dados de saúde agora" (excludentes); sem pré-marcação | Guarda estado, data, versão do texto e quem consentiu |
| Recusa | Pula PAR-Q, condições, dor, cirurgia e medicamento; grava "dado de saúde não informado"; o envio e a AT seguem normalmente | **Decisão:** o PAR-Q (exigência da lei estadual de SP para a prática) também pode ser recusado? Recomendo confirmar com o DPO; se não puder, a recusa vale só para o restante |
| Menor de 18 | Se a data de nascimento indicar menos de 18, a tela mostra o texto do responsável e o aceite fica "em nome de" (campo `quem consentiu`: aluno ou responsável) | Convive com a regra atual de menor de 15 |
| IA e dado de saúde | A IA só recebe campos de saúde com consentimento "dado"; com recusa ou revogação, saem | Reuso da regra de gate já existente |
| Respostas antigas | Contam como consentimento dado pelo texto antigo (`legado`); nada muda nelas | Sem reescrever dados |
| Aviso de Privacidade | Página pública `/privacidade/pre-anamnese`, texto fixo do documento e **campos preenchidos em Configurações** | A página **não publica** enquanto houver [colchete] vazio |
| Dados da empresa | Nova área em Configurações > Anamnese > "Privacidade e LGPD": razão social, CNPJ, endereço, nome do fornecedor de WhatsApp, prazos de retenção, DPO (nome, e-mail, telefone), canal de revogação, link do aviso | Substitui o checklist da seção 7 do documento |
| Mensagem 1 | Novo texto padrão do convite do prospect (8 a 10 minutos + link do aviso + link do formulário), nova variável `{{link_aviso}}` | O modelo editável continua valendo |
| Mensagem 4 | Novo tipo "Confirmação" (prospect e aluno), variáveis `{{data}}`, `{{horario}}`, `{{unidade}}`, enviada depois do envio do formulário | Exige mudar o disparo (ver Fase 3) |
| Revogação | Registro na ficha (data, canal, quem registrou); efeito: o dado de saúde some das telas e da IA; roteiro do documento exibido para a recepção | **Decisão:** revogar também apaga o dado, ou só oculta? (obrigações de guarda, ex. PAR-Q) |
| Retenção | Rotina diária: **modo relatório primeiro** (lista o que seria eliminado, sem apagar), depois eliminação/anonimização após OK | Prazos dependem da decisão da usuária |

## 4. Fases (cada uma com ramo, testes, revisão e OK antes de mesclar)
**Fase 1: Aviso de Privacidade e dados da empresa** (front + 1 migração, sem função)
- Tabela de configuração por rede (razão social, CNPJ, endereço, fornecedor de WhatsApp, DPO, prazos, canal de revogação, versão do aviso) com RLS (só administrador grava).
- Tela em Configurações > Anamnese (novo cartão "Privacidade e LGPD") com checklist do que falta e prévia.
- Página pública `/privacidade/pre-anamnese` com o texto da seção 2 do documento, preenchida pelos campos; some se faltar campo obrigatório.
- Entregável de risco zero: pode ir antes das outras.

**Fase 2: Consentimento de saúde no formulário** (front + migração + reimplantação de `preanamnesis-public`)
- Regra compartilhada (`preanamnesisV2.ts`): nova tela `consent_saude` antes do PAR-Q, campo de decisão (`autorizo`/`recuso`), texto de menor de 18, telas de saúde condicionadas ao consentimento, `sanitize` remove respostas de saúde na recusa, `derive` devolve o estado.
- Banco: colunas novas em `student_anamnesis_versions` (`health_consent_status`, `health_consent_at`, `health_consent_text_version`, `health_consent_by`); as três RPCs de envio e a de correção passam a gravar e a aceitar recusa (mesmo padrão de reescrita por definição viva da migração 0049); as respostas antigas valem como `legado`.
- Primeira tela: aceite amplo vira ciência do aviso (depende da decisão jurídica); nova versão de texto `lgpd/modelo-2026-12`.
- Cartão do professor: indicador "dado de saúde não informado" quando houver recusa; o AP-08 explica "aluno optou por não informar dados de saúde: conduzir de forma conservadora" e não pede confirmações.
- IA: sem campos de saúde na recusa ou na revogação.

**Fase 3: Mensagens de WhatsApp** (front + função `anamnesis-dispatch`)
- Novos textos padrão (convite com aviso, 8 a 10 minutos) e variável `{{link_aviso}}` (vem da Fase 1); validação do editor aceita a variável.
- Tipo "Confirmação": enviada depois do envio do formulário (rotina de disparo detecta formulário preenchido sem confirmação enviada); só em modo teste como o resto do disparo, até a usuária liberar.

**Fase 4: Revogação** (front + migração)
- Tabela de eventos de consentimento (append-only: concedido, recusado, revogado; data, canal, responsável); cartão "Consentimento de saúde" na ficha; botão "Registrar revogação" (perfis a definir) com o roteiro do documento; efeito de ocultar dado e retirar da IA; eliminação imediata só se a usuária decidir.

**Fase 5: Retenção** (função agendada)
- Rotina diária **só relatório** até haver OK; depois eliminação/anonimização do dado de saúde de prospect que não se matriculou, e de aluno após o prazo pós-contrato (precisa de definição de "fim do contrato", hoje vindo do EVO).
- Destrutiva: exige decisão registrada em `docs/05-decisoes.md` e backup antes.

Ordem recomendada: **1, 2, 3, 4, 5**. A Fase 1 não depende de nada; a 2 depende de decisões abaixo; a 3 usa a Fase 1; a 4 depende da 2.

## 5. Implantação e custo
- **Migrações:** Fases 1, 2 e 4 (uma cada). Eu escrevo e testo num Postgres local; você roda no SQL editor, como nas anteriores.
- **Funções de borda a reimplantar:** `preanamnesis-public` (Fase 2) e `anamnesis-dispatch` (Fase 3), mais a função da rotina de retenção (Fase 5). **O saldo de créditos do Lovable está perto de 1**; cada reimplantação custou de 0,5 a 1,5. Convém juntar as mudanças de função de cada fase numa única reimplantação e repor créditos antes da Fase 2.
- Publicação do site depois de cada fase.

## 6. Riscos
- **Jurídico:** o texto e a base legal precisam de revisão; o que o documento diz sobre o PAR-Q, menores e retenção pode divergir da lei estadual e das regras de guarda de prontuário. Não publicar antes da revisão.
- **Quem já respondeu:** respostas antigas seguem como `legado`; não pedimos novo consentimento retroativo sem decisão da usuária.
- **Recusa e segurança:** sem PAR-Q nem condições, o professor perde informação; o documento resolve com aula conservadora e indicador visível. O indicador precisa aparecer no cartão do professor, no resumo e na agenda da aula.
- **Eliminação:** a Fase 5 apaga dado de verdade; por isso começa só com relatório.
- **Link do aviso nas mensagens:** se a página estiver incompleta, a variável fica vazia; a Fase 1 bloqueia o envio sem aviso publicado.
- **Mensagem 4 por WhatsApp:** aumenta o volume de envios da instância; respeita os limites e a pausa já existentes.

## 7. Decisões pendentes (preciso da usuária)
1. **O PAR-Q entra na recusa?** (recomendação: confirmar com o DPO; padrão provisório: a recusa pula tudo menos o PAR-Q)
2. **Aceite geral da 1ª tela:** vira só ciência do aviso (recomendado, conforme o documento) ou continua com aceite?
3. **Revogação:** só oculta o dado de saúde (recomendado até haver orientação do DPO) ou também elimina?
4. **Prazos de retenção:** aluno (sugestão do documento: 5 anos) e prospect (30 a 60 dias).
5. **Dados da empresa e do DPO** (razão social, CNPJ, endereço, nome, e-mail e telefone do encarregado, canal de revogação) e **o fornecedor de WhatsApp** (hoje o disparo usa a Evolution API em instância própria: informar esse nome no aviso?).
6. **Onde publicar o aviso:** página do próprio sistema (recomendado) ou site da Leven.
7. **Menor de 18:** vale o texto do responsável a partir de 18 anos incompletos em todo o formulário, inclusive membros?
8. **Mensagem de confirmação:** só para prospect (como no documento) ou também para aluno?

## 8. Como será testado
Testes automáticos de regra (recusa pula as telas de saúde; `sanitize` remove respostas; menor de 18; respostas antigas como `legado`), de tela (aceite e recusa excludentes e nunca pré-marcados) e de mensagem (variáveis); migrações testadas num Postgres local; no fim, roteiro manual com o aluno de teste: aceitar, recusar, menor de idade, revogar.
