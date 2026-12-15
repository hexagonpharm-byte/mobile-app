-- Hexagon Pharm app: catalog, settings, staff and orders.
-- Decided 2026-12-16 (docs/DECISIONS.md): Supabase is the backend, flat 80 EGP shipping,
-- payment = cash on delivery / Vodafone Cash / InstaPay, orders seen by staff on an admin page.

-- ===== Catalog =====
create table public.products (
  id                  text primary key,              -- e.g. 'nano-gutis'
  family              text not null,                 -- nanobee, bacillus, nanochest, gutis, jaguar, nanolase, nanovita
  sort_order          int  not null default 0,
  name_en             text not null,
  name_ar             text not null,
  form_en             text,
  form_ar             text,
  pack_en             text,
  pack_ar             text,
  image_url           text,
  featured            boolean not null default false,
  coming_soon         boolean not null default false,
  composition_en      jsonb  not null default '[]',  -- [{n: name, r: role, a: amount}]
  composition_ar      jsonb  not null default '[]',
  composition_note_en text,
  composition_note_ar text,
  uses_en             text[] not null default '{}',
  uses_ar             text[] not null default '{}',
  dose_en             text,
  dose_ar             text,
  warnings_en         text[],
  warnings_ar         text[],
  is_active           boolean not null default true,
  created_at          timestamptz not null default now(),
  updated_at          timestamptz not null default now()
);

create table public.product_sizes (
  id          bigint generated always as identity primary key,
  product_id  text not null references public.products(id) on delete cascade,
  label_en    text not null,                         -- 'Box', 'Bottle', '20 ml'
  label_ar    text not null,
  price_egp   numeric(10,2) not null check (price_egp > 0),
  image_url   text,
  sort_order  int not null default 0,
  is_active   boolean not null default true,
  unique (product_id, label_en)
);
create index product_sizes_product_id_idx on public.product_sizes(product_id);

-- One row only. Staff can change these without a new app release.
create table public.settings (
  id                int primary key default 1 check (id = 1),
  shipping_fee_egp  numeric(10,2) not null check (shipping_fee_egp >= 0),
  company_whatsapp  text not null check (company_whatsapp ~ '^01[0125][0-9]{8}$'),
  updated_at        timestamptz not null default now()
);

-- People allowed into the admin page. Rows are added by the owner (logins: still to decide).
create table public.staff (
  user_id     uuid primary key references auth.users(id) on delete cascade,
  created_at  timestamptz not null default now()
);

-- ===== Orders =====
create table public.orders (
  id               uuid primary key default gen_random_uuid(),
  order_number     bigint generated always as identity unique,
  idempotency_key  uuid not null unique,             -- a retry after a network error never makes a 2nd order (AC-O-10)
  created_at       timestamptz not null default now(),
  customer_name    text not null check (length(btrim(customer_name)) between 1 and 200),
  customer_phone   text not null check (customer_phone ~ '^01[0125][0-9]{8}$'),
  city             text not null check (length(btrim(city)) between 1 and 200),
  address          text not null check (length(btrim(address)) between 1 and 1000),
  notes            text check (notes is null or length(notes) <= 1000),
  payment_method   text not null check (payment_method in ('cod', 'vodafone_cash', 'instapay')),
  subtotal_egp     numeric(10,2) not null,
  shipping_egp     numeric(10,2) not null,
  total_egp        numeric(10,2) not null,
  status           text not null default 'new',      -- the list of statuses is still to decide
  whatsapp_sent_at timestamptz,                      -- set by the WhatsApp sender (AC-O-14, AC-O-16)
  whatsapp_error   text
);

create table public.order_items (
  id              bigint generated always as identity primary key,
  order_id        uuid   not null references public.orders(id) on delete cascade,
  product_id      text   not null references public.products(id),
  size_id         bigint not null references public.product_sizes(id),
  product_name_en text   not null,                   -- copied at order time, so later edits don't change old orders
  product_name_ar text   not null,
  size_label_en   text   not null,
  size_label_ar   text   not null,
  unit_price_egp  numeric(10,2) not null,
  quantity        int    not null check (quantity > 0),
  line_total_egp  numeric(10,2) not null
);
create index order_items_order_id_idx   on public.order_items(order_id);
create index order_items_product_id_idx on public.order_items(product_id);
create index order_items_size_id_idx    on public.order_items(size_id);

-- ===== Who can do what (Row Level Security) =====
create function public.is_staff() returns boolean
language sql stable security definer set search_path = ''
as $$ select exists (select 1 from public.staff where user_id = (select auth.uid())); $$;
revoke execute on function public.is_staff() from public, anon;
grant  execute on function public.is_staff() to authenticated;

alter table public.products      enable row level security;
alter table public.product_sizes enable row level security;
alter table public.settings      enable row level security;
alter table public.staff         enable row level security;
alter table public.orders        enable row level security;
alter table public.order_items   enable row level security;

-- Everyone (app users, signed in or not) can read the catalog and settings.
create policy "Read active products" on public.products for select to anon, authenticated using (is_active or (select public.is_staff()));
create policy "Read active sizes"    on public.product_sizes for select to anon, authenticated using (is_active or (select public.is_staff()));
create policy "Read settings"        on public.settings for select to anon, authenticated using (true);

-- Only staff change the catalog, prices and settings.
create policy "Staff add products"    on public.products      for insert to authenticated with check ((select public.is_staff()));
create policy "Staff edit products"   on public.products      for update to authenticated using ((select public.is_staff())) with check ((select public.is_staff()));
create policy "Staff add sizes"       on public.product_sizes for insert to authenticated with check ((select public.is_staff()));
create policy "Staff edit sizes"      on public.product_sizes for update to authenticated using ((select public.is_staff())) with check ((select public.is_staff()));
create policy "Staff edit settings"   on public.settings      for update to authenticated using ((select public.is_staff())) with check ((select public.is_staff()));

-- Orders: no one reads them except staff. Customers create orders only through place_order() below.
create policy "Staff read orders"      on public.orders      for select to authenticated using ((select public.is_staff()));
create policy "Staff update orders"    on public.orders      for update to authenticated using ((select public.is_staff())) with check ((select public.is_staff()));
create policy "Staff read order items" on public.order_items for select to authenticated using ((select public.is_staff()));
create policy "Staff see own staff row" on public.staff      for select to authenticated using (user_id = (select auth.uid()));

-- ===== Placing an order =====
-- The app sends only product sizes and quantities. Prices and shipping are read here, on the server,
-- so the total can't be changed from the phone (AC-O-3, AC-O-11).
create function public.place_order(
  p_idempotency_key uuid,
  p_customer_name   text,
  p_customer_phone  text,
  p_city            text,
  p_address         text,
  p_notes           text,
  p_payment_method  text,
  p_items           jsonb    -- [{"size_id": 12, "quantity": 2}, ...]
)
returns table (order_id uuid, order_number bigint, subtotal_egp numeric, shipping_egp numeric, total_egp numeric)
language plpgsql security definer set search_path = ''
as $$
#variable_conflict use_column
declare
  v_order    public.orders%rowtype;
  v_shipping numeric(10,2);
  v_item     jsonb;
  v_qty      int;
  v_size     record;
  v_subtotal numeric(10,2) := 0;
begin
  -- Same key again (the app retried after a network error): return the first order, never a duplicate.
  select * into v_order from public.orders o where o.idempotency_key = p_idempotency_key;
  if found then
    return query select v_order.id, v_order.order_number, v_order.subtotal_egp, v_order.shipping_egp, v_order.total_egp;
    return;
  end if;

  if p_items is null or jsonb_typeof(p_items) <> 'array' or jsonb_array_length(p_items) = 0 then
    raise exception 'EMPTY_CART';
  end if;

  select s.shipping_fee_egp into v_shipping from public.settings s where s.id = 1;

  insert into public.orders (idempotency_key, customer_name, customer_phone, city, address, notes,
                             payment_method, subtotal_egp, shipping_egp, total_egp)
  values (p_idempotency_key, btrim(p_customer_name),
          -- accept Arabic-Indic digits, spaces and dashes: '٠١٠ ١٢٣' -> '010123'
          regexp_replace(translate(coalesce(p_customer_phone, ''), '٠١٢٣٤٥٦٧٨٩', '0123456789'), '[[:space:]-]', '', 'g'),
          btrim(p_city), btrim(p_address), nullif(btrim(p_notes), ''),
          p_payment_method, 0, v_shipping, 0)
  returning * into v_order;

  for v_item in select * from jsonb_array_elements(p_items) loop
    v_qty := (v_item ->> 'quantity')::int;
    if v_qty is null or v_qty < 1 then
      raise exception 'BAD_QUANTITY';
    end if;

    select ps.id, ps.product_id, ps.label_en, ps.label_ar, ps.price_egp, p.name_en, p.name_ar
      into v_size
      from public.product_sizes ps
      join public.products p on p.id = ps.product_id
     where ps.id = (v_item ->> 'size_id')::bigint
       and ps.is_active and p.is_active and not p.coming_soon;
    if not found then
      raise exception 'PRODUCT_NOT_AVAILABLE';
    end if;

    insert into public.order_items (order_id, product_id, size_id, product_name_en, product_name_ar,
                                    size_label_en, size_label_ar, unit_price_egp, quantity, line_total_egp)
    values (v_order.id, v_size.product_id, v_size.id, v_size.name_en, v_size.name_ar,
            v_size.label_en, v_size.label_ar, v_size.price_egp, v_qty, v_size.price_egp * v_qty);

    v_subtotal := v_subtotal + v_size.price_egp * v_qty;
  end loop;

  update public.orders o
     set subtotal_egp = v_subtotal, total_egp = v_subtotal + v_shipping
   where o.id = v_order.id
  returning * into v_order;

  return query select v_order.id, v_order.order_number, v_order.subtotal_egp, v_order.shipping_egp, v_order.total_egp;
end;
$$;
revoke execute on function public.place_order(uuid, text, text, text, text, text, text, jsonb) from public;
grant  execute on function public.place_order(uuid, text, text, text, text, text, text, jsonb) to anon, authenticated;
