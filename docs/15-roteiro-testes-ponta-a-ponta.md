# Roteiro de testes de ponta a ponta: AT → WhatsApp → pré-anamnese → leitura pelo personal → revogação

**Data:** 28/12/2026. **Quem executa:** você (celular + 2 contas do Leven). **O que eu faço:** depois de cada bloco você me diz "bloco X feito" e eu confiro no banco, só com ids e contagens, sem dado pessoal.
**Regra de ouro:** tudo em **modo teste**. O envio real só no bloco 9, e só para o celular de alguém da equipe.

## Como marcar
Em cada passo: ✅ passou · ❌ falhou (anote o que apareceu) · ➖ não deu para testar.
Se falhar, **pare no passo**, tire print e me mande: não continue, porque os passos seguintes dependem dele.

## Bloco 0: antes de começar (10 min)
| # | O quê | Esperado |
|---|---|---|
| 0.1 | O **site está publicado** (Lovable → Publicar) depois do commit `c4dbf30` ou mais novo | Abrir `…/aviso/UCB` mostra o aviso sem a linha "Leven · nome da unidade" |
| 0.2 | **Chave do WhatsApp em TESTE** (WhatsApp → "Para quem as mensagens vão") | Chave desligada ("Envio real" desligado). Pelo menos 1 número de teste cadastrado e 1 instância conectada |
| 0.3 | **Aluno de teste:** prospect "TESTE" com celular seu, **AT futura** (uma unidade, ex. Campo Belo), com um personal ligado | A AT aparece na agenda/aulas teste |
| 0.4 | **Duas contas**: A = personal que dá a AT; B = outro personal **sem** aula com o aluno TESTE. Mais a sua conta de administrador | Login das 3 funcionando |
| 0.5 | Aba anônima do celular para os links do aluno | — |

## Bloco 1: o aviso de privacidade (5 min)
| # | Passo | Esperado |
|---|---|---|
| 1.1 | Abrir `…/aviso/UCB` no celular | 10 seções, texto legível, **sem** linha "Leven · …" no topo |
| 1.2 | Procurar os campos amarelos | **"a preencher"** aparece onde a unidade não cadastrou (hoje: encarregado, e-mail do encarregado, operadora de WhatsApp, canal de revogação). Razão social, CNPJ, endereço e prazos preenchidos |
| 1.3 | Abrir `…/aviso/XYZ` (código errado) | Mensagem "Não encontramos o aviso desta unidade", **sem** dado de outra unidade |
| 1.4 | Abrir `…/privacidade/pre-anamnese?unidade=UCB` (endereço antigo) | Abre o mesmo aviso |

## Bloco 2: o convite no WhatsApp (10 min)
| # | Passo | Esperado |
|---|---|---|
| 2.1 | Na ficha do aluno TESTE, ou na AT, clicar **Enviar WhatsApp** | Janela "Enviar WhatsApp" diz **Modo teste** e mostra para quem vai (números de teste) |
| 2.2 | Confirmar | Toast de envio em modo teste. A mensagem chega nos **números de teste**, não no celular do aluno |
| 2.3 | Ler a mensagem no WhatsApp | Começa com **[TESTE]**; **3 parágrafos separados por linha em branco**; "Oi, TESTE!"; "8 a 10 minutos"; link do aviso **curto** (`…/aviso/UCB`); link do formulário **curto** (`…/p#token=…`, 32 caracteres) |
| 2.4 | Clicar no link do aviso a partir do WhatsApp | Abre o aviso (passo 1.1) |
| 2.5 | Clicar de novo em **Reenviar WhatsApp** logo em seguida (3 vezes seguidas) | **Sem espera e sem limite** em modo teste. Cada reenvio chega e **troca o link** |
| 2.6 | Abrir o **link da 1ª mensagem** (o antigo) | Mostra: "Este link foi substituído por um mais recente. Peça um novo link à academia." Não abre o formulário |
| 2.7 | Só no admin: anotar o horário do envio | Eu confiro o registro do envio e que `test_mode` foi verdadeiro |

## Bloco 3: o formulário do aluno (20 min)
Use o **link da última mensagem**, no celular, na aba anônima.
| # | Passo | Esperado |
|---|---|---|
| 3.1 | Abrir o link | Abre o formulário, endereço fica limpo (sem `#token`) |
| 3.2 | **Atualizar a página (F5)** no meio | Continua no formulário, sem perder o acesso |
| 3.3 | Tela do **consentimento de saúde** | O texto fala em autorizar/não autorizar o conjunto dos dados de saúde, e o link do aviso funciona |
| 3.4 | **CPF e dados do cadastro** | CPF vem travado (não editável) |
| 3.5 | **Objetivos:** tentar marcar **6** | O limite é 5 (só na tela por enquanto) |
| 3.6 | Tentar enviar com um campo obrigatório vazio | Mostra o erro do campo, não envia |
| 3.7 | Preencher tudo e enviar | Tela "Concluído". O link **deixa de abrir o formulário** (uso único) |
| 3.8 | Reabrir o mesmo link | Mostra: "Esta pré-anamnese já foi preenchida. Obrigado! …" **Não mostra as respostas** (a visão pública foi removida pelo Fernando) |

## Bloco 4: o que a equipe vê (15 min)
**Conta A** (personal da AT):
| # | Passo | Esperado |
|---|---|---|
| 4.1 | Abrir a **AT** (`/aula-teste/…`) e a **ficha** do aluno TESTE | Mostra a pré-anamnese recebida e o resumo. Estado do consentimento correto (autorizou) |
| 4.2 | Ler o resumo da IA | Só aparece se o consentimento de saúde foi dado |
| 4.3 | Abrir a anamnese completa (janela e página) | Abre, com as respostas |

**Conta B** (personal **sem** aula com o aluno TESTE):
| # | Passo | Esperado |
|---|---|---|
| 4.4 | Procurar o aluno TESTE e abrir a anamnese | **Não deve ver as respostas de saúde** (a regra da migração 0067). Anote o que aparece |
| 4.5 | Abrir a tela da AT pelo endereço `/aula-teste/…` | ⚠️ **Provavelmente ainda abre**: é o passo 2 do acesso, ainda não feito. Anote o resultado: ele define o próximo trabalho |

**Conta de administrador:**
| # | Passo | Esperado |
|---|---|---|
| 4.6 | Abrir a mesma anamnese | Abre |
| 4.7 | Me avisar "bloco 4 feito" | **Eu confiro:** os registros de leitura (`health_read`) do A e do admin existem, e o do B **não** existe para esse aluno |

## Bloco 5: recusar o consentimento de saúde (15 min)
Crie um **segundo aluno de teste** (ou reabra o fluxo com novo envio) e, no formulário:
| # | Passo | Esperado |
|---|---|---|
| 5.1 | Na tela de consentimento, **não autorizar** | O formulário segue só com os dados sem saúde; o **PAR-Q continua sendo perguntado** |
| 5.2 | Enviar | Concluído |
| 5.3 | Equipe: abrir a ficha | Aparece "não autorizou"; **sem dados de saúde**; **sem resumo de IA com saúde** |

## Bloco 6: revogar depois de autorizar (10 min)
Com o aluno do bloco 3 (que autorizou):
| # | Passo | Esperado |
|---|---|---|
| 6.1 | Na ficha, no cartão do consentimento, **Registrar revogação** (admin ou quem tiver permissão) | Janela pede confirmação; só registra depois de marcar a confirmação |
| 6.2 | Confirmar | Estado vira "revogado". Os dados de saúde **deixam de ser exibidos** |
| 6.3 | Gerar um resumo de IA da ficha | Não envia dado de saúde |
| 6.4 | Me avisar "bloco 6 feito" | **Eu confiro** o evento de revogação (`health_consent_events`) e que as respostas continuam guardadas, só ocultas |

## Bloco 7: situações de borda (20 min)
| # | Passo | Esperado |
|---|---|---|
| 7.1 | Aluno **sem celular válido**, chave em teste | Envio em teste continua indo para os números de teste (não depende do celular do aluno) |
| 7.2 | **AT já passada** ou **preenchida**: tentar enviar | Recusa com mensagem clara |
| 7.3 | **Link com token alterado** (apagar um caractere) | Mostra: "Link inválido. Confira se o endereço foi copiado inteiro…", sem erro técnico |
| 7.4 | **Dois cliques rápidos** em Enviar | Um envio só, ou dois com o segundo trocando o link; nunca um link quebrado sem aviso |
| 7.5 | Abrir o formulário em **celular pequeno** (e/ou modo retrato) | Nada cortado, botões alcançáveis |

## Bloco 8: sincronização com o EVO (10 min)
| # | Passo | Esperado |
|---|---|---|
| 8.1 | Painel EVO (duplo fator) | "Conectado", com validade futura. Se expirou, informe o código novo |
| 8.2 | Sincronização automática | Cartões "Agenda", "Aulas teste", "Alunos" com status "ok" nas 4 unidades e horário recente |
| 8.3 | **Sincronizar agora** (manual) de 1 unidade e "Sincronizar aulas teste" | Conclui sem erro; a AT do aluno TESTE continua com o mesmo personal |
| 8.4 | No EVO, **trocar o instrutor** da AT do aluno TESTE e sincronizar | O personal da AT muda no Leven; a **conta A perde** o acesso e a nova ganha (testa a regra "quem dá a aula") |

## Bloco 9: envio REAL (só no fim, 10 min)
⚠️ Faça só se os blocos 1 a 6 passaram e **sem aluno de verdade**.
| # | Passo | Esperado |
|---|---|---|
| 9.1 | Trocar o cadastro do aluno TESTE para o **celular de alguém da equipe** (não de aluno) | — |
| 9.2 | WhatsApp → ligar **Envio real** (aparece a confirmação "Ligar o envio real?") | Só liga com instância conectada |
| 9.3 | Enviar a mensagem manual para o aluno TESTE | Janela mostra **Envio real** e o final do número; a mensagem chega **sem [TESTE]** nesse celular, com texto e links iguais ao teste |
| 9.4 | Reenviar logo em seguida | **Recusa:** "Aguarde 15 minutos entre os envios" |
| 9.5 | **Desligar o envio real** ao terminar | Volta para teste |
| 9.6 | Conferir se o aviso do passo 1.2 ainda tem "a preencher" | Se tiver, **não ligar o envio real para alunos** antes de cadastrar o encarregado e a operadora |

## Bloco 10: e-mail
Fora deste roteiro: o e-mail continua em modo teste, com o próprio interruptor e a própria lista de unidades liberadas.

## O que eu preciso de volta
1. Quais passos ficaram ❌ ou ➖, com print.
2. Texto exato da mensagem que chegou (passo 2.3), com o token trocado por `…`.
3. O resultado do passo **4.4** e **4.5** (acesso do personal B).
4. Os horários dos passos 2.2, 3.7, 6.2, para eu cruzar com o banco.

## O que sei de antemão que pode falhar (hipóteses)
- **4.5:** a tela da AT libera o personal da unidade (passo 2 do acesso).
- **3.5 / 3.6:** o limite de 5 objetivos e o campo obrigatório só valem na tela; quem chamar a função direto passa.
- **4.2 / "Como conduzir":** o modelo de IA `gpt-6-luna` falha em "Como conduzir".
- **Registro de leitura:** só grava depois de o site ser publicado.
- **Nada disso foi testado no navegador por mim.** Este roteiro é para descobrir o que eu não vi.
