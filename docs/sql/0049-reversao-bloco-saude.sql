-- Reversão da migração 0049 (bloco de saúde PA-10 a PA-15 + confirmação obrigatória do AP-08).
-- A migração guardou as definições ORIGINAIS das 4 funções em public.backup_function_defs_0049; esta reversão as restaura.
-- Não apaga nenhum dado. As funções auxiliares pa_* podem ficar (ninguém mais as usa depois da reversão).
DO $$
DECLARE r record;
BEGIN
  IF (SELECT count(*) FROM public.backup_function_defs_0049) <> 4 THEN RAISE EXCEPTION 'backup incompleto: nada foi restaurado'; END IF;
  FOR r IN SELECT def FROM public.backup_function_defs_0049 LOOP EXECUTE r.def; END LOOP;
END $$;
-- Depois de conferir que tudo voltou ao normal (opcional):
-- DROP FUNCTION public.pa_pain_rows(jsonb), public.pa_pains_text(jsonb), public.pa_surgery_rows(jsonb), public.pa_surgery_text(jsonb), public.pa_med_items(jsonb), public.pa_med_text(jsonb);
-- DROP TABLE public.backup_function_defs_0049;
