# Ajuste dos prompts da IA para as motivações da PA-07 (RASCUNHO, NÃO aplicado)

Contexto: a PA-07 deixa de ter texto livre e passa a ter até 3 motivações marcadas por objetivo (eram 4 até 07/12/2026). A entrada da IA ganhou `motivacoes_do_aluno` (lista); o texto antigo continua vindo em `resposta_do_aluno` só para respostas já enviadas. Hoje os dois prompts falam em "resposta do aluno". Aplicar só com OK da usuária (escrita no banco de produção; reversão abaixo). Estado conferido em 01/12/2026 (só leitura).

## 1. `pa07_direcionamento` (system_prompt)
**Trocar** estes trechos do texto atual:
1. "o objetivo, a resposta do próprio aluno sobre o que espera melhorar no dia a dia (ou null) e o prazo que ele deseja"
   **por** "o objetivo, as motivações que o próprio aluno marcou (`motivacoes_do_aluno`, lista de até 3 opções; em respostas antigas pode vir vazia), o texto livre de respostas antigas (`resposta_do_aluno`, ou null) e o prazo que ele deseja".
2. "retome com as palavras do próprio aluno o que ele disse esperar"
   **por** "retome as motivações que o aluno marcou (destaque as mais relevantes, sem copiar a lista inteira) ou, em respostas antigas, as palavras dele".
3. "Se a resposta do aluno for curta, genérica ou nula, oriente o professor a fazer perguntas abertas para descobrir o que ele espera mudar."
   **por** "Se não houver motivações marcadas nem texto, ou se forem genéricas, oriente o professor a fazer perguntas abertas para descobrir o que o motiva".
4. Acrescentar: "As motivações são opções fixas escolhidas pelo aluno; não as trate como diagnóstico nem como relato clínico."

Restante igual (JSON de saída, 60 palavras, regras de não inventar, não diagnosticar, linguagem neutra, não citar identificação).

## 2. `anamnesis_summary` (system_prompt)
**Trocar** "use a resposta do aluno com fidelidade e não invente motivações" **por** "use as motivações marcadas pelo aluno (ou a resposta em texto, em respostas antigas) com fidelidade e não invente motivações". O trecho "quando a resposta for curta ou ausente, sugira pontos para aprofundar a conversa" passa a "quando houver poucas motivações ou nenhuma".

## 3. Como aplicar e reverter
- Fazer por `UPDATE ai_prompts SET system_prompt = replace(system_prompt, '<trecho antigo>', '<trecho novo>') WHERE key = '<chave>' AND tenant_id = '<tenant>'`, uma troca por vez, conferindo que cada `replace` encontrou o trecho (comparar `length` antes e depois). Guardar o texto original antes (os dois prompts tinham 1.541 e 4.533 caracteres em 01/12/2026).
- Reversão: repetir o `replace` com os trechos invertidos, ou restaurar o texto guardado.
- Não mexer em `user_template` nem em `max_tokens`.
- **Quando:** junto da publicação, porque a entrada nova só existe com o site novo. Antes disso o prompt antigo continua certo.
