# Prompt `pa07_direcionamento` antes do ajuste de 07/12/2026 (motivação em até 3)

Linha `ai_prompts` id `a050bb05-31e2-47a9-9e79-577435d4c0f7`, chave `pa07_direcionamento`. Só o trecho abaixo mudou.

**Antes:** `...as motivações que o próprio aluno marcou (motivacoes_do_aluno, lista de até 4 opções; em respostas antigas pode vir vazia)...`

**Depois:** `...as motivações que o próprio aluno marcou (motivacoes_do_aluno, lista de até 3 opções, ou até 4 em respostas enviadas antes de 07/12/2026; em respostas antigas pode vir vazia)...`

## Reversão
```sql
UPDATE public.ai_prompts
SET system_prompt = replace(system_prompt, 'lista de até 3 opções, ou até 4 em respostas enviadas antes de 07/12/2026;', 'lista de até 4 opções;')
WHERE id = 'a050bb05-31e2-47a9-9e79-577435d4c0f7';
```
