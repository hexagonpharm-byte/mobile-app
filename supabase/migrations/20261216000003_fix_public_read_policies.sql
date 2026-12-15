-- Fix: the public (anon) role could not read the catalog, because the read policy called
-- is_staff(), which anon may not execute. Split the read policies: the public sees active rows,
-- signed-in users see active rows, and staff also see hidden ones.

drop policy "Read active products" on public.products;
drop policy "Read active sizes"    on public.product_sizes;

create policy "Public reads active products" on public.products      for select to anon          using (is_active);
create policy "Users read active products"   on public.products      for select to authenticated using (is_active or (select public.is_staff()));
create policy "Public reads active sizes"    on public.product_sizes for select to anon          using (is_active);
create policy "Users read active sizes"      on public.product_sizes for select to authenticated using (is_active or (select public.is_staff()));
