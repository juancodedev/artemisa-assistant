-- Seed: Demo psychologist (the only one for Phase 1)
-- Reuses the existing row when numero_whatsapp already exists so remote and
-- fresh-reset environments converge on the same profile without changing its ID.
insert into public.psicologos (
  nombre,
  numero_whatsapp,
  meta_phone_number_id,
  modalidad,
  direccion,
  precio,
  tipo_de_cita,
  sistemas_de_salud,
  link_calcom,
  horarios
) values (
  'Ps. Sofía Martínez',
  '+5491123456789',
  '1365377426656451',
  'Online (Google Meet) y Presencial',
  'Av. Providencia 1234, Of. 405, Providencia, Santiago',
  '$35.000 CLP por sesión de 50 minutos (boleta reembolsable en Isapre)',
  'Sesión psicológica individual (50 min)',
  ARRAY['Particular (Reembolso Isapre)'],
  'https://calendar.app.google/PPQRpj5U1ugJ4c8EA',
  'Lunes a viernes de 09:00 a 18:00 hrs.'
)
on conflict (numero_whatsapp) do update
set
  nombre = excluded.nombre,
  meta_phone_number_id = excluded.meta_phone_number_id,
  modalidad = excluded.modalidad,
  direccion = excluded.direccion,
  precio = excluded.precio,
  tipo_de_cita = excluded.tipo_de_cita,
  sistemas_de_salud = excluded.sistemas_de_salud,
  link_calcom = excluded.link_calcom,
  horarios = excluded.horarios;
