-- Meus gastos: tabelas e regras de acesso.
-- Cole tudo no SQL Editor do Supabase e clique em Run.
-- Cada pessoa só lê e altera as próprias linhas (Row Level Security).

create table if not exists public.profiles (
  user_id    uuid primary key default auth.uid() references auth.users on delete cascade,
  settings   jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.transactions (
  id         uuid primary key,
  user_id    uuid not null default auth.uid() references auth.users on delete cascade,
  date       date not null,
  type       text not null check (type in ('receita','despesa','investimento')),
  cat        text not null,
  sub        text not null default '',
  descr      text not null default '',
  pay        text not null default '',
  value      numeric(12,2) not null,
  paid       boolean not null default false,
  created_at timestamptz not null default now()
);
create index if not exists transactions_user_date on public.transactions (user_id, date);

create table if not exists public.budgets (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  year    int  not null,
  data    jsonb not null,
  primary key (user_id, year)
);

create table if not exists public.debts (
  id          uuid primary key,
  user_id     uuid not null default auth.uid() references auth.users on delete cascade,
  name        text not null,
  keyword     text not null default '',
  inst        numeric(12,2) not null default 0,
  total       int not null default 0,
  paid_before int not null default 0
);

alter table public.profiles     enable row level security;
alter table public.transactions enable row level security;
alter table public.budgets      enable row level security;
alter table public.debts        enable row level security;

drop policy if exists "so_o_dono" on public.profiles;
drop policy if exists "so_o_dono" on public.transactions;
drop policy if exists "so_o_dono" on public.budgets;
drop policy if exists "so_o_dono" on public.debts;

create policy "so_o_dono" on public.profiles     for all to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "so_o_dono" on public.transactions for all to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "so_o_dono" on public.budgets      for all to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "so_o_dono" on public.debts        for all to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

grant select, insert, update, delete on public.profiles, public.transactions, public.budgets, public.debts to authenticated;
revoke all on public.profiles, public.transactions, public.budgets, public.debts from anon;
