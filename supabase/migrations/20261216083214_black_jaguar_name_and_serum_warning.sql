-- Approved by the user 2026-12-16: Arabic product name, and the bee allergy warning on the serum.
update public.products set name_ar = 'هكسا بلاك جاجوار', updated_at = now() where id = 'black-jaguar';
update public.products set warnings_en = array['Not for people allergic to bee stings or bee products.'], warnings_ar = array['غير مناسب لمن لديهم حساسية من لسع النحل أو منتجات النحل.'], updated_at = now() where id = 'nanobee-serum' and warnings_en is null;
