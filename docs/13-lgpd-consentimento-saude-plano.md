# Plano: Aviso de Privacidade, consentimento de saúde e mensagens da pré-anamnese (LGPD)

Estado: **plano de 07/12/2026; etapas 1a, 2 e 4 entregues até 08/12/2026; análise de 10/12/2026 no `main` `20ecb12` (nenhum código novo de LGPD desde 08/12; ver a seção 0.1).** Da parte do plano, só a **Fase 1a** foi implementada, por Fernando Moraes (veja a seção 0). Fonte: documento "Leven - Textos Base - Pré-Anamnese LGPD" da usuária (cópia em `docs/13-anexo-textos-base-lgpd.md`) e leitura do `main` do app (`6c4b5ee`). Sem dados pessoais. **Os textos jurídicos precisam de revisão do encarregado (DPO) ou de advogado antes de publicar; eu implemento o que está no documento, não valido o conteúdo legal.**

## 0. Atualização de 08/12/2026: o que o código já tem e o que isso muda [V, `main` `f6e4397`, banco conferido em leitura]
**Já feito pelo Fernando (PR #27, migração `0055_unit_privacy_settings.sql`, aplicada no banco):**
- Tabela `unit_privacy_settings` **por unidade** (não por rede, como eu havia proposto): razão social, CNPJ (numérico ou alfanumérico, com validação), endereço, encarregado (nome, e-mail, telefone), canal de revogação, fornecedor de WhatsApp, prazo de guarda do aluno (meses) e do lead (dias). Tela em **Unidades → Editar → Privacidade (LGPD)**, só administrador. `src/lib/unitPrivacy.ts` já tem `missingFields` (o que falta preencher). **Hoje nenhuma unidade tem dados** (0 linhas) e nada disso chega ao aluno.
- Isso cobre o item 7 do documento (checklist) e a decisão 5 (campos e prazos): **a Fase 1 do plano passa a ser só a página pública do aviso e o uso desses campos** (Fase 1b), usando a tabela dele, sem criar outra. A chave de unidade da aula teste é a unidade do prospect/da aula.

**Atualização dos PRs #28 e #29 (migração `0056_units_company_data.sql`, aplicada no banco; último commit `410d53c`):**
- **Razão social, CNPJ e endereço passaram para o cadastro da unidade** (`units.legal_name`, `units.cnpj`, `units.address`). As colunas `controller_*` de `unit_privacy_settings` ficaram **sem uso**. A página do aviso lê a empresa de `units` e o resto de `unit_privacy_settings`.
- **O que `missingFields` exige hoje para o aviso:** só o **e-mail do encarregado** e os **dois prazos de guarda**. **Lacuna:** o texto do aviso (item 2.1 do documento) precisa de razão social, CNPJ e endereço, que **não** entram nessa checagem. A Fase 1b deve bloquear a publicação também sem `units.legal_name`, `units.cnpj` e `units.address`.
- **Regras de preenchimento que o texto do aviso e da tela de consentimento devem seguir:** canal de revogação em branco = vale o e-mail do encarregado; nome e telefone do encarregado opcionais; "Operador Whatsapp" opcional (o parágrafo do aviso sobre plataforma de terceiro só aparece se estiver preenchido).
- **Banco hoje [V, 08/12]:** 4 unidades, **nenhuma** com razão social, CNPJ, endereço, e-mail do encarregado ou prazos preenchidos. A Fase 1b não publica nada enquanto isso não for preenchido.
- **Numeração:** a próxima migração é **`0057`** (o `0056` já existe).

**Alterações de 02/12 que mudam o plano:**
- **Link único com visão do professor (PR #25, migrações 0053/0054) e conversa presencial pelo link (PR #26):** depois que o prospect preenche, o **mesmo link** abre, sem login, o resumo com alertas de saúde (PAR-Q, dor, lesão, medicamento) e o roteiro presencial, e permite salvar a conversa (`save_presential_anamnesis_by_link`). Vale 30 dias depois da aula. **O banco mostra que o interruptor `trial_public_link_mode` está LIGADO** em pelo menos um tenant, ou seja, isso está em uso. **Impacto direto na LGPD:** o aviso do documento promete acesso só do professor responsável e da coordenação, mas esse link dá acesso a quem o tiver, e o dono do link é o próprio prospect. Precisa de decisão antes de publicar o aviso (decisão 9).
- **A regra do AP-08 existe em duas funções de banco** (`save_presential_anamnesis` e `save_presential_anamnesis_by_link`, esta já com as regras 0049 a 0052). **Qualquer mudança do AP-08 (por exemplo, a recusa de saúde) precisa ser aplicada nas duas.** O resumo do link (`trialLinkView.ts`/`publicAnswers`) também precisa respeitar recusa e revogação.
- **Construtor de formulários (etapas 1 a 5, PRs #20 a #24):** ainda **não é usado pelo aluno**; o formulário público continua sendo o `preanamnesisV2.ts`. Por isso o consentimento de saúde entra no formulário atual; a paleta do construtor já tem o campo "Aceite" (grupo "Termos e consentimento") para uso futuro, e o bloco "Resumo por IA" tem "marcações que a IA pode ler" (saúde, lesão, medicamento): **a IA do construtor também deverá respeitar recusa e revogação**.
- **Meu bloco de saúde e o AP-08 (0049 a 0052)** não mudam o consentimento (continua a caixa única da 1ª tela), mas definem as telas de saúde que a recusa vai pular.
- **Links:** os motivos de link (`expired`, `filled` etc., `linkStatus.ts`) podem ganhar o motivo `privacy_pending` se o aviso ainda não estiver publicado.
- **Numeração de migrações:** os arquivos vão até `0055` e há **dois `0053`** (o dele e o meu); o histórico interno do Lovable usa outra contagem. Próximas migrações: `0057` em diante. Conferir o nome antes de criar.
- **Créditos do Lovable:** perto de 1. Cada reimplantação custa de 0,5 a 1,5.

### 0.1 Análise de 10/12/2026 (`main` `20ecb12`; banco conferido depois que o projeto voltou ao alcance, no workspace "Leven")
- **Entregue:** 1a (dados por unidade, Fernando), 2 (consentimento de saúde, migração 0060) e 4 (revogação que oculta, migração 0061). As funções foram reimplantadas em 08/12 (commit `382d687`).
- **Mudou desde 08/12, sem ser LGPD, mas com efeito nela:** (1) **webhooks** (#33/#34, migrações 0064/0065) mandam a um sistema externo nome, e-mail, telefone, nascimento e IDs do EVO de cada aula teste nova (sem CPF e sem saúde): é **compartilhamento com terceiro** e contradiz a frase do aviso "não compartilhados com terceiros"; (2) EVO com duplo fator e token fora do navegador (#31, #36, #37, migrações 0062/0063/0066): segurança, sem impacto no plano; (3) migrações **0062 a 0066 já usadas**: próxima livre `0067`; (4) commits vazios de sincronização em 10/12 após **nova reconexão do GitHub**; o projeto saiu do alcance do meu acesso ao Lovable.
- **Banco em 10/12 [V]:** 4 unidades, **todas com razão social, CNPJ e endereço**, **todas com os dois prazos de guarda** e com canal de revogação (e-mail por padrão); **nenhuma com e-mail do encarregado** (bloqueia o aviso). Consentimento novo **em uso**: 1 consentimento dado (08/12 19:26 UTC), 0 recusas, **0 revogações** (nunca testada em produção), 44 versões v2 anteriores como "legado". Funções de revogação presentes. **Link público do professor continua ligado.** **Webhook:** 1 ativo, destino `painel.academialeven.com.br` (painel da própria Leven), 3 entregas enviadas: **não é terceiro** (o alerta anterior fica rebaixado a "citar o painel no aviso e cobrir a retenção").
- **Ainda falta:** 1b página pública do aviso; preencher as 4 unidades; 3 mensagens de WhatsApp (convite com `{{link_aviso}}`, confirmação); 5 retenção e eliminação; decisão do link público do professor (ligado em 08/12); decisão sobre o webhook; revisão jurídica; **confirmar publicação do site** e testar etapas 2 e 4 com o aluno de teste.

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
| Dados da empresa | **Já existem por unidade** (Unidades → Editar → Privacidade): razão social, CNPJ, endereço, DPO, canal de revogação, fornecedor de WhatsApp e prazos | Falta preencher; a página do aviso usa a unidade do prospect |
| Mensagem 1 | Novo texto padrão do convite do prospect (8 a 10 minutos + link do aviso + link do formulário), nova variável `{{link_aviso}}` | O modelo editável continua valendo |
| Mensagem 4 | Novo tipo "Confirmação" (prospect e aluno), variáveis `{{data}}`, `{{horario}}`, `{{unidade}}`, enviada depois do envio do formulário | Exige mudar o disparo (ver Fase 3) |
| Revogação | Registro na ficha (data, canal, quem registrou); efeito: o dado de saúde some das telas e da IA; roteiro do documento exibido para a recepção | **Decisão:** revogar também apaga o dado, ou só oculta? (obrigações de guarda, ex. PAR-Q) |
| Retenção | Rotina diária: **modo relatório primeiro** (lista o que seria eliminado, sem apagar), depois eliminação/anonimização após OK | Prazos dependem da decisão da usuária |

## 4. Fases (cada uma com ramo, testes, revisão e OK antes de mesclar)
**Fase 1a: dados de privacidade por unidade: FEITA pelo Fernando (PR #27, migração 0055 aplicada).** Falta **preencher os dados** (hoje 0 unidades preenchidas) e informar prazos.

**Fase 1b: Aviso de Privacidade publicado** (front, sem função, sem migração nova)
- Página pública `/privacidade/pre-anamnese` (e por unidade, ex. `?unidade=`), com o texto da seção 2 do documento preenchido com `unit_privacy_settings` da unidade do prospect; leitura pública só dos campos necessários (a tabela é só do administrador: precisa de uma **função ou visão segura de leitura pública** mínima, sem expor o resto).
- A página **não publica** (mostra "em preparação") enquanto faltar e-mail do encarregado, prazos **ou** razão social, CNPJ e endereço da unidade (os três últimos vêm de `units` e hoje não entram em `missingFields`).
- Texto do documento com os pontos que dependem de decisão (decisão 9: link público do professor; decisão 6: onde publicar).
- Risco baixo: pode ir antes das outras.

**Fase 2: Consentimento de saúde no formulário** (front + migração + reimplantação de `preanamnesis-public`)
- Regra compartilhada (`preanamnesisV2.ts`): nova tela `consent_saude` antes do PAR-Q, campo de decisão (`autorizo`/`recuso`), texto de menor de 18, telas de saúde condicionadas ao consentimento, `sanitize` remove respostas de saúde na recusa, `derive` devolve o estado.
- **Aplicar a mudança do AP-08 nas duas funções de banco** (`save_presential_anamnesis` e `save_presential_anamnesis_by_link`) e fazer o resumo do link público (`publicAnswers`) respeitar recusa.
- Banco: colunas novas em `student_anamnesis_versions` (`health_consent_status`, `health_consent_at`, `health_consent_text_version`, `health_consent_by`); as três RPCs de envio e a de correção passam a gravar e a aceitar recusa (mesmo padrão de reescrita por definição viva da migração 0049); as respostas antigas valem como `legado`.
- Primeira tela: aceite amplo vira ciência do aviso (depende da decisão jurídica); nova versão de texto `lgpd/modelo-2026-12`.
- Cartão do professor: indicador "dado de saúde não informado" quando houver recusa; o AP-08 explica "aluno optou por não informar dados de saúde: conduzir de forma conservadora" e não pede confirmações.
- IA: sem campos de saúde na recusa ou na revogação.

**Fase 3: Mensagens de WhatsApp** (front + função `anamnesis-dispatch`)
- Novos textos padrão (convite com aviso, 8 a 10 minutos) e variável `{{link_aviso}}` (vem da Fase 1); validação do editor aceita a variável.
- Tipo "Confirmação": enviada depois do envio do formulário (rotina de disparo detecta formulário preenchido sem confirmação enviada); só em modo teste como o resto do disparo, até a usuária liberar.

**Fase 4: Revogação** (front + migração; também apaga o dado de saúde do resumo do link público e da IA do construtor)
- Tabela de eventos de consentimento (append-only: concedido, recusado, revogado; data, canal, responsável); cartão "Consentimento de saúde" na ficha; botão "Registrar revogação" (perfis a definir) com o roteiro do documento; efeito de ocultar dado e retirar da IA; eliminação imediata só se a usuária decidir.

**Fase 5: Retenção** (função agendada)
- Rotina diária **só relatório** até haver OK; depois eliminação/anonimização do dado de saúde de prospect que não se matriculou, e de aluno após o prazo pós-contrato (precisa de definição de "fim do contrato", hoje vindo do EVO).
- Destrutiva: exige decisão registrada em `docs/05-decisoes.md` e backup antes.

Ordem recomendada: **1b, 2, 3, 4, 5**. A Fase 1b só precisa que as unidades estejam preenchidas; a 2 depende de decisões abaixo; a 3 usa a Fase 1; a 4 depende da 2.

## 5. Implantação e custo
- **Migrações:** Fase 1b (função de leitura pública), 2 e 4; a partir de `0057`. Eu escrevo e testo num Postgres local; você roda no SQL editor, como nas anteriores.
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
5. **Valores dos dados de privacidade** (a tela já existe; falta preencher: razão social, CNPJ, endereço, DPO, canal de revogação) e **o fornecedor de WhatsApp** (o disparo usa a Evolution API em instância própria: informar esse nome no aviso?).
6. **Onde publicar o aviso:** página do próprio sistema (recomendado) ou site da Leven.
7. **Menor de 18:** vale o texto do responsável a partir de 18 anos incompletos em todo o formulário, inclusive membros?
8. **Mensagem de confirmação:** só para prospect (como no documento) ou também para aluno?
9. **Link público com visão do professor (modo teste, ligado hoje):** continua ligado? O aviso diz que só o professor e a coordenação acessam; esse link dá acesso a quem o tiver (o prospect). Opções: desligar até haver login/identificação, manter e ajustar o texto do aviso, ou limitar o que o link mostra (sem saúde). Recomendo **limitar o que o link mostra** e revisar com o DPO.
10. **Preencher os dados de privacidade das unidades** (quem preenche e quando): sem eles a Fase 1b não publica.

## 8. Como será testado
Testes automáticos de regra (recusa pula as telas de saúde; `sanitize` remove respostas; menor de 18; respostas antigas como `legado`), de tela (aceite e recusa excludentes e nunca pré-marcados) e de mensagem (variáveis); migrações testadas num Postgres local; no fim, roteiro manual com o aluno de teste: aceitar, recusar, menor de idade, revogar.
