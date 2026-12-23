-- Permite guardar la validación de días en la tabla avisos (ejecutado en producción el 23-dic-2026).
-- La regla original solo admitía 'normal' y 'error', así que Supabase rechazaba cada validación.
alter table public.avisos drop constraint avisos_estado_check, add constraint avisos_estado_check check (estado in ('normal','error','validado','pendiente'));
