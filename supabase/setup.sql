-- Loja Amostra — tabelas e segurança (RLS)
-- Rode este arquivo inteiro no SQL Editor do Supabase, uma única vez.
-- Visitante: lê produtos ativos/configurações e cria pedido.
-- Dono (usuário autenticado): edita tudo e lê/muda pedidos.

create table if not exists public.loja_settings (
  id int primary key,
  data jsonb not null default '{}'::jsonb
);
create table if not exists public.loja_categories (
  id text primary key, data jsonb not null, criado_em timestamptz default now());
create table if not exists public.loja_products (
  id text primary key, data jsonb not null, criado_em timestamptz default now());
create table if not exists public.loja_zones (
  id text primary key, data jsonb not null, criado_em timestamptz default now());
create table if not exists public.loja_coupons (
  id text primary key, data jsonb not null, criado_em timestamptz default now());
create table if not exists public.loja_orders (
  id text primary key, data jsonb not null, criado_em timestamptz default now());

alter table public.loja_settings   enable row level security;
alter table public.loja_categories enable row level security;
alter table public.loja_products   enable row level security;
alter table public.loja_zones      enable row level security;
alter table public.loja_coupons    enable row level security;
alter table public.loja_orders     enable row level security;

-- Leitura pública (vitrine)
drop policy if exists "leitura publica settings"   on public.loja_settings;
drop policy if exists "leitura publica categories" on public.loja_categories;
drop policy if exists "leitura publica products"   on public.loja_products;
drop policy if exists "leitura publica zones"      on public.loja_zones;
drop policy if exists "leitura publica coupons"    on public.loja_coupons;
create policy "leitura publica settings"   on public.loja_settings   for select using (true);
create policy "leitura publica categories" on public.loja_categories for select using (true);
create policy "leitura publica products"   on public.loja_products
  for select using (coalesce((data->>'ativo')::boolean, true) or auth.role() = 'authenticated');
create policy "leitura publica zones"      on public.loja_zones      for select using (true);
create policy "leitura publica coupons"    on public.loja_coupons    for select using (true);

-- Cliente cria pedido (não lê pedidos de ninguém)
drop policy if exists "cliente cria pedido" on public.loja_orders;
create policy "cliente cria pedido" on public.loja_orders for insert with check (true);

-- Dono autenticado faz tudo
do $$
declare t text;
begin
  foreach t in array array['loja_settings','loja_categories','loja_products',
                           'loja_zones','loja_coupons','loja_orders']
  loop
    execute format('drop policy if exists "dono total" on public.%I', t);
    execute format(
      'create policy "dono total" on public.%I for all to authenticated using (true) with check (true)', t);
  end loop;
end $$;

-- Fotos de produto e logo
insert into storage.buckets (id, name, public)
values ('loja-fotos', 'loja-fotos', true)
on conflict (id) do nothing;

drop policy if exists "fotos leitura publica" on storage.objects;
drop policy if exists "fotos escrita dono"    on storage.objects;
create policy "fotos leitura publica" on storage.objects
  for select using (bucket_id = 'loja-fotos');
create policy "fotos escrita dono" on storage.objects
  for all to authenticated
  using (bucket_id = 'loja-fotos') with check (bucket_id = 'loja-fotos');
