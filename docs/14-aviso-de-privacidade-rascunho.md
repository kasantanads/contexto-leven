# Aviso de Privacidade da pré-anamnese: rascunho 1 (28/12/2026)

> **Atualização 28/12/2026 (noite): implementado no ramo `feat/aviso-privacidade` do app (`746f286`, ainda não mesclado).**
> Decisões da usuária: (1) **sem seção de hospedagem e sem seção de IA** e, por isso, sem campos novos nem migração; (2) tudo o que depende de informação da Leven vem do cadastro da unidade, e **o que estiver vazio aparece como "a preencher"**. O texto final está em `supabase/functions/_shared/privacyNotice.ts` do app; este arquivo guarda o raciocínio. Onde este rascunho fala de `[CONFIRMAR]` de hospedagem, IA e sistema externo, vale a decisão acima.
> **Atenção (registrada, não bloqueia):** o resumo por IA da anamnese hoje envia o conteúdo a um fornecedor de IA (`[V]` 15/12) e esse fato **não consta** do aviso publicado. A revisão jurídica deve decidir se o aviso precisa citá-lo (a LGPD pede transparência sobre os operadores e, em transferência para fora do Brasil, sobre ela).

**Status:** rascunho para revisão da usuária e, depois, revisão jurídica. **Não publicar** antes disso.
**Base:** seção 2 do documento "Leven - Textos Base - Pré-Anamnese LGPD" (`docs/13-anexo-textos-base-lgpd.md`), ajustada ao que o sistema faz hoje.

## Como ler este rascunho
- `{{campo}}` é preenchido pelo sistema com os dados da unidade do aluno (razão social, CNPJ e endereço vêm de `units`; encarregado, operadora de WhatsApp e prazos vêm de `unit_privacy_settings`).
- `[CONFIRMAR: ...]` é um fato que só a Leven sabe e que precisa de resposta antes de publicar.
- `[DEPENDE: ...]` é uma frase que só pode valer depois que o sistema passar a cumpri-la.
- Onde o modelo original dizia "professor", aqui diz "personal", como no resto do sistema.

## O que mudou em relação ao modelo, e por quê (todos `[V]` no código e no banco, 15/12 e 28/12/2026)
| Modelo original | O que o sistema faz | O que fiz no rascunho |
|---|---|---|
| "acesso … limitado ao personal da aula e à supervisão" | Hoje todo personal do tenant lê todas as anamneses (a regra de acesso é por rede, não por aluno). O link público do personal segue aberto no modo teste. | Descrevi o acesso como "equipe autorizada da Leven, com login e senha". **Decisão 1 abaixo.** |
| "com acesso registrado" | Nada registra leitura de dado de saúde (só o consentimento e a revogação são registrados). | Retirei. Só volta quando o registro existir. |
| "armazenados de forma criptografada" | A criptografia em repouso é da plataforma de hospedagem `[H]`, não uma camada da Leven. | Troquei por "ambiente com controle de acesso", sem prometer criptografia própria. |
| "não são compartilhados com terceiros" | O resumo por IA envia o conteúdo da anamnese a um fornecedor de IA. Há também hospedagem, plataforma de WhatsApp e um webhook para sistema externo (sem dado de saúde). | Criei a seção "Com quem os dados passam", com cada operador. |
| Eliminação "em até 30 a 60 dias" | Os prazos estão gravados nas 4 unidades (60 meses e 60 dias), mas **não existe rotina que elimine**. | Marquei `[DEPENDE]`. A rotina (etapa 5) precisa existir antes de publicar. |
| Consentimento "para item específico" | O sistema recusa tudo ou nada. | O texto fala em autorizar ou não o conjunto dos dados de saúde. |

---

## Aviso de Privacidade: pré-anamnese da aula experimental
*Versão {{versao}} · atualizado em {{data}}*

### 1. Quem é a controladora
{{razao_social}}, inscrita no CNPJ {{cnpj}}, com sede em {{endereco}} (unidade {{unidade}}), é a controladora dos dados pessoais tratados nesta pré-anamnese. Isso significa que a Leven decide como e por que seus dados são usados e responde por eles.

### 2. Quais dados coletamos e para quê
- **Dados de identificação e rotina** (nome, CPF, contato, data de nascimento, profissão, disponibilidade e objetivos de treino): para organizar a sua aula experimental e, se você decidir se matricular, iniciar o seu acompanhamento.
- **Dados de saúde** (condições diagnosticadas, dor ou lesão, cirurgias, medicamentos de uso contínuo): somente para que o personal conduza a sua aula experimental com segurança.
- **Questionário PAR-Q** (prontidão para atividade física): é exigido para a prática de atividade física e continua sendo respondido mesmo que você prefira não informar os demais dados de saúde. `[CONFIRMAR: decisão jurídica sobre o PAR-Q na recusa, pendente com o DPO]`

Parte dos dados de identificação (nome, contato e data de nascimento) já vem do seu cadastro na Leven. Você confere e corrige no formulário.

### 3. Por que podemos tratar seus dados (base legal)
- **Dados de identificação e rotina:** procedimento preliminar relacionado a um possível contrato, a pedido seu (Art. 7º, inciso V, da LGPD). Você pediu a aula experimental e informou esses dados para viabilizá-la.
- **Dados de saúde:** o seu consentimento específico e destacado (Art. 11, inciso I). Você escolhe se autoriza ou prefere não informar. Pode mudar de ideia a qualquer momento (veja o item 9). Se você preferir não informar, a aula acontece normalmente, de forma mais conservadora.

### 4. Quem tem acesso
Têm acesso aos seus dados a equipe autorizada da Leven: os personal trainers, a supervisão e a coordenação técnica das unidades, e a recepção, cada um com login e senha pessoais. `[CONFIRMAR: decisão 1, se o acesso do personal será limitado aos próprios alunos antes de publicar; se sim, trocar por "o personal responsável pela sua aula e a supervisão da unidade"]`

### 5. Com quem os dados passam (operadores)
Para o sistema funcionar, alguns fornecedores tratam dados em nome da Leven, sob contrato e só para esta finalidade:
- **Hospedagem e banco de dados:** `[CONFIRMAR: nome do fornecedor e país/região do servidor]`.
- **Envio de mensagens por WhatsApp:** {{operadora_whatsapp}}. `[CONFIRMAR: nome da plataforma e se há contrato de operação]`
- **Sistema de gestão da academia (EVO):** de onde vêm os dados do seu cadastro.
- **Ferramenta de inteligência artificial:** veja o item 6.
- **Sistema de relacionamento da Leven:** recebe nome, e-mail, telefone e data de nascimento de quem agenda aula experimental, sem nenhum dado de saúde. `[CONFIRMAR: nome do sistema e quem é o responsável por ele]`

Não vendemos seus dados e não os compartilhamos para fins de marketing de terceiros.

### 6. Inteligência artificial
Usamos uma ferramenta de inteligência artificial para **resumir** as suas respostas e sugerir ao personal pontos de atenção na aula. O personal revisa o resultado, e a IA não toma decisão sozinha.
- Os dados de saúde só são enviados à ferramenta se você tiver **autorizado** o seu tratamento. Se você preferiu não informar, ou revogou, eles não vão.
- Fornecedor: `[CONFIRMAR: OpenAI, e se os dados são tratados fora do Brasil; se sim, citar a transferência internacional (Art. 33 da LGPD) e a garantia usada]`.

### 7. Como protegemos
Os dados de saúde são coletados em formulário próprio, com link pessoal e de uso limitado, e **não** como mensagem de texto no WhatsApp. Ficam armazenados em ambiente com controle de acesso e login individual. `[DEPENDE: registro de acesso aos dados de saúde; só incluir "e cada acesso fica registrado" quando existir]`

### 8. Por quanto tempo guardamos
- **Se você se tornar aluno(a):** durante o vínculo e por até {{retencao_aluno_meses}} meses depois do encerramento do contrato.
- **Se fizer a aula experimental e não se matricular:** seus dados são eliminados ou anonimizados em até {{retencao_lead_dias}} dias depois da aula. `[DEPENDE: rotina de eliminação (etapa 5); hoje só o prazo está cadastrado, e nada elimina sozinho]`

### 9. Seus direitos e como exercê-los
A qualquer momento, mesmo antes de se matricular, você pode: confirmar quais dados temos sobre você; pedir correção; pedir eliminação ou anonimização; pedir portabilidade; **revogar o consentimento** para dado de saúde.

Fale com o nosso Encarregado de Proteção de Dados (DPO), {{dpo_nome}}, pelo e-mail {{dpo_email}}{{dpo_telefone_frase}}. {{canal_revogacao}} Você também pode falar com a recepção da unidade.

Quando você revoga, o dado de saúde deixa de ser exibido e de ser enviado à IA. `[CONFIRMAR: decisão 3 do plano: revogar apenas oculta o dado ou também apaga; o texto deve dizer o que de fato acontece]`

### 10. Menores de 18 anos
Se você tem menos de 18 anos, o consentimento para dado de saúde deve ser dado pelo seu responsável legal, que preenche esta etapa junto com você.

### 11. Mudanças neste aviso
Se este aviso mudar, publicamos a nova versão nesta página, com a data. As respostas que você já enviou continuam valendo conforme o aviso da época em que foram dadas.

---

## O que o sistema precisa ter para o aviso valer (resumo)
1. Coluna `notice_url` por unidade e campo na tela (tópico 2 da sequência de produção).
2. Página pública com este texto e os `{{campos}}` preenchidos; ela **não abre** enquanto faltar razão social, CNPJ, endereço, e-mail do encarregado ou prazos.
3. Encarregado (DPO) e operadora de WhatsApp preenchidos nas 4 unidades (hoje 0 de 4).
4. Rotina de eliminação (retenção) e, se for mantida a frase, registro de acesso.
5. Ajuste do item "consentimento" da tela do aluno para os mesmos termos deste aviso (referências "item 2.4" e "item 2.8" do documento original viram os itens 4 e 9 daqui).

## Decisões que preciso da usuária antes de publicar
1. **Acesso:** publicar com a frase "equipe autorizada" e corrigir o sistema depois, ou limitar o acesso do personal aos próprios alunos antes de publicar (migração + registro de acesso)?
2. **IA:** confirmar o fornecedor e onde os dados são tratados.
3. **Hospedagem e WhatsApp:** nome do fornecedor e país/região; há contrato de operação?
4. **Sistema de relacionamento (webhook):** qual é, e de quem é.
5. **Revogação:** oculta ou apaga?
6. **PAR-Q na recusa:** decisão do DPO.
7. **Quem preenche** razão social, CNPJ, endereço, encarregado e operadora nas 4 unidades.
8. **Revisão jurídica** do texto final.
