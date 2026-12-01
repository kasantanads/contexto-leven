# Novo modelo de pré-anamnese: o que mudou na PA-07 e plano (proposta de 01/12/2026, NADA implementado)

Fonte: arquivo HTML "Anamnese Leven atualizada, seção 09 dores", enviado pela usuária (protótipo navegável com três abas: aluno, professor e desenvolvedor), lido em 01/12/2026. Comparado com o `main` do app (`preanamnesisV2.ts`, `RankField.tsx`, `priorityGuidance.ts`). O exemplo do protótipo tem dados fictícios; nenhum dado dele foi copiado. Foco: PA-07. Marcas: `[V]` verificado no arquivo e no código.

## 1. O que mudou na PA-07 [V]
| Ponto | Hoje no Leven | Modelo novo |
|---|---|---|
| Pergunta e limite | "Se você pudesse escolher até 5 objetivos... em ordem de prioridade de 1 a 5?" | **Igual** (texto e limite 5) |
| Objetivos disponíveis | Os marcados na PA-06 (32 itens) | **Igual**. A lista da PA-06 não mudou (conferi item a item) |
| Escolha da posição | 1ª a 5ª, uma por objetivo; a tela **esconde** as posições já usadas (mesclado em 25/11) | Seletor com as 5 posições; se a posição já é de outro, mostra um alerta "Essa posição já foi atribuída..." e zera. **O Leven já está melhor aqui** |
| Detalhe da 1ª a 3ª, pergunta 1 | "O que você espera que melhore no seu dia a dia ao alcançar esse objetivo?", **texto livre**, até 600 caracteres, obrigatório | **"O que motiva você a alcançar este objetivo?"**, **múltipla escolha** com 14 opções (abaixo), sem texto livre |
| Detalhe da 1ª a 3ª, pergunta 2 | "Em quanto tempo gostaria de alcançar este objetivo?", 4 faixas, obrigatória | **Igual** nas faixas (1 a 3, 3 a 6, 6 a 9, 9 a 12 meses); vira lista suspensa em vez de botões |
| 4ª e 5ª | Só a posição | **Igual** |
| Obrigatoriedade | Para 1ª a 3ª: texto e prazo obrigatórios (`rankProblems`) | O protótipo só exige **pelo menos 1 objetivo priorizado**; motivadores e prazo **não são validados** |
| Condição de aparecer | Aparece se houver pelo menos 1 objetivo marcado | A tabela de especificação diz "**só se a PA-06 tiver mais de 5 opções**" e o resumo usa os marcados como prioridades quando são 5 ou menos; mas a tela aparece com 1 ou mais. **Inconsistência no próprio modelo** |
| Dado gravado | Lista ordenada `{objetivo, prioridade, importancia_dia_a_dia (texto), prazo_desejado}` | Lista ordenada `{objetivo, prioridade, motivadores (lista), prazo_desejado}`, sem detalhes para 4ª e 5ª |
| Visão do professor | Cartão com a resposta do aluno + **"Como conduzir" gerado por IA** (prompt `pa07_direcionamento`), 1ª a 3ª | Tabela Prioridade, Objetivo, "Importância / motivação" (motivadores separados por ";"), Prazo, mais um bloco de **"Direcionamento" com dicas FIXAS** escolhidas por palavra-chave do motivador (5 grupos + uma dica padrão) |
| Conversa presencial (AP-02) | Usa as prioridades no texto da pergunta | **Igual** |

**As 14 opções de motivação:** Melhorar a autoestima; Sentir-se mais saudável; Melhorar minha saúde e prevenir problemas; Realizar as tarefas do dia a dia com mais facilidade; Participar de campeonato ou desafio esportivo; Alcançar um resultado estético; Ter mais confiança com meu corpo; Sentir menos dores e desconfortos; Ter mais disposição e energia; Reduzir o estresse e me sentir melhor emocionalmente; Dormir melhor; Ter mais autonomia e independência; Acompanhar minha família e aproveitar momentos de lazer; Melhorar meu desempenho em uma atividade ou esporte. (Há sobreposição entre "Sentir-se mais saudável" e "Melhorar minha saúde e prevenir problemas".)

## 2. Conflitos com decisões já tomadas
1. **Direcionamento fixo x IA.** Em 23/11 a usuária decidiu que o direcionamento **não é texto fixo** (removidos `GUIA_COM_RESPOSTA` e `GUIA_SEM_RESPOSTA`; hoje é gerado por IA). O protótipo volta a texto fixo por regras de palavra-chave.
2. **Posição repetida:** o protótipo mostra alerta; o Leven esconde a posição (pedido da usuária em 25/11). Manter o do Leven.
3. **Obrigatoriedade:** o Leven exige resposta e prazo; o protótipo não exige.

## 3. O que a mudança toca no app
- **Regras compartilhadas** (`preanamnesisV2.ts`: `rankItems`, `rankProblems`, `cleanRank`, `direcionamento`, textos `RANK_Q2`) e o validador do servidor; usadas por funções de borda, então a validação nova só vale depois de **reimplantar** (hoje depende do Lovable, sem créditos, ou do jeito que o colaborador usa).
- **Tela:** `RankField.tsx` (página pública e editor de correção): troca a caixa de texto por 14 caixas de seleção e o prazo por lista suspensa, mantendo a regra de esconder posições ocupadas.
- **Respostas antigas:** continuam existindo com `importancia_dia_a_dia` (texto). A leitura e o cartão do professor precisam aceitar os dois formatos (como já foi feito do formato antigo para o atual).
- **Modelos de anamnese (admin):** o texto editável da pergunta de detalhe (PA-07.02) deixa de fazer sentido como texto livre; ajustar o editor.
- **IA:** o prompt do resumo (`anamnesis_summary`) e o `pa07_direcionamento` citam a "resposta do aluno" em texto; passam a receber os motivadores como lista (entrada mais estruturada).
- **Sem migração de banco:** a PA-07 fica num campo JSON da versão da anamnese.

## 4. Plano proposto (cada fase com ramo, revisão e OK; só a PA-07 por enquanto)
1. **Decidir** os pontos da seção 5.
2. **Regras e tipos** (puros e testados): novo formato com `motivadores`, leitura dos dois formatos, validação, e a lista das 14 opções.
3. **Tela** (`RankField`): caixas de seleção + prazo; testes.
4. **Cartão do professor** e conversa presencial: mostrar motivadores e aceitar o formato antigo.
5. **IA**: adaptar a entrada do `pa07_direcionamento` e do resumo; decidir o papel das dicas fixas.
6. **Servidor**: validação nova nas funções e reimplantação.
7. **Conferência** com uma pré-anamnese de teste e com uma resposta antiga.

## 5. Decisões pendentes
1. **Motivadores no lugar do texto livre:** confirmar que o texto livre **sai de vez** (o protótipo não tem "Outro" nem campo aberto) ou se entra um "Outro (descreva)".
2. **Limite de motivadores por objetivo** (o protótipo não limita).
3. **Obrigatoriedade** para 1ª a 3ª: exigir pelo menos 1 motivador e o prazo (recomendado, como hoje) ou deixar opcional como no protótipo.
4. **Condição de aparecer** (mais de 5 objetivos marcados, ou sempre que houver objetivo marcado como hoje).
5. **Direcionamento:** manter a IA (recomendado, com os motivadores como entrada e as dicas fixas como reserva se a IA falhar) ou adotar só as dicas fixas.
6. **Opções repetidas** ("Sentir-se mais saudável" x "Melhorar minha saúde e prevenir problemas"): manter as duas?

## 6. Fora da PA-07 (anotado para o próximo passo, não analisado a fundo)
- PA-10/PA-11 (dor): registros repetíveis com regiões do corpo, tempo, **escala de intensidade 0 a 10** e acompanhamento por fisioterapeuta e médico; PA-13 e PA-15 viram registros repetíveis (cirurgias e medicamentos).
- `hasHealth`: no protótipo conta também "Não" na PA-10 (o AP-08 apareceria quando PA-10 foi respondida); no app, só dor, lesão, cirurgia, medicamento, condição ou PAR-Q "sim".
- Conversa presencial AP-08 com confirmação de dor.
