-- 010: Replace legacy scheduling links with the Google Calendar appointment link.

update public.psicologos
set link_calcom = 'https://calendar.app.google/PPQRpj5U1ugJ4c8EA'
where link_calcom ilike '%cal.com%'
   or numero_whatsapp = '+5491123456789';
