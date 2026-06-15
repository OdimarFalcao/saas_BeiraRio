-- =============================================================
-- Beira do Rio — Schema do banco (Postgres / Supabase)
-- Executar no SQL Editor do painel Supabase (uma vez)
-- =============================================================

-- ---------- TABELAS ----------

-- Perfis de usuário (espelha auth.users)
create table public.profiles (
  id uuid primary key references auth.users on delete cascade,
  nome text not null,
  papel text not null default 'garcom' check (papel in ('admin', 'garcom'))
);

-- Cardápio
create table public.products (
  id bigint generated always as identity primary key,
  nome text not null,
  preco numeric(10,2) not null check (preco >= 0),
  categoria text not null check (categoria in
    ('porcoes', 'refeicoes', 'bebidas_nao_alcoolicas', 'bebidas_alcoolicas')),
  vai_para_cozinha boolean not null default false,
  ativo boolean not null default true,
  criado_em timestamptz not null default now()
);

-- Comandas
create table public.tabs (
  id bigint generated always as identity primary key,
  identificacao text not null,            -- mesa ou nome do cliente
  status text not null default 'aberta' check (status in ('aberta', 'fechada')),
  aberta_em timestamptz not null default now(),
  fechada_em timestamptz,
  total numeric(10,2)                     -- preenchido no fechamento
);

-- Itens da comanda
create table public.tab_items (
  id bigint generated always as identity primary key,
  tab_id bigint not null references public.tabs on delete cascade,
  product_id bigint not null references public.products,
  quantidade int not null default 1 check (quantidade > 0),
  obs text,                               -- ex.: "baião de 2" ou "sem vinagrete"
  status text not null default 'pendente' check (status in ('pendente', 'entregue')),
  criado_em timestamptz not null default now()
);

create index idx_tab_items_tab on public.tab_items (tab_id);
create index idx_tab_items_status on public.tab_items (status);
create index idx_tabs_status on public.tabs (status);

-- ---------- RLS (Row Level Security) ----------

alter table public.profiles  enable row level security;
alter table public.products  enable row level security;
alter table public.tabs      enable row level security;
alter table public.tab_items enable row level security;

-- Helper: usuário logado é admin?
create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path = '' as
$$ select exists (select 1 from public.profiles
                  where id = auth.uid() and papel = 'admin') $$;

-- profiles: cada um lê o próprio; admin lê/edita todos
create policy "ler proprio perfil" on public.profiles
  for select to authenticated using (id = auth.uid() or public.is_admin());
create policy "admin gerencia perfis" on public.profiles
  for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- products: qualquer logado lê; só admin escreve
create policy "ler cardapio" on public.products
  for select to authenticated using (true);
create policy "admin gerencia cardapio" on public.products
  for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- tabs e tab_items: qualquer logado (garçom/admin) opera
create policy "operar comandas" on public.tabs
  for all to authenticated using (true) with check (true);
create policy "operar itens" on public.tab_items
  for all to authenticated using (true) with check (true);

-- ---------- REALTIME (tela da cozinha) ----------

alter publication supabase_realtime add table public.tab_items;
alter publication supabase_realtime add table public.tabs;
