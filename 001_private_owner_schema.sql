-- NextMatch Personal Freelance
-- Eseguire nel SQL Editor del proprio progetto Supabase.
-- Ogni riga appartiene all'utente autenticato tramite owner_id + RLS.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  profession text not null default '',
  tax_notes text not null default '',
  updated_at timestamptz not null default now()
);

create table if not exists public.work_entries (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  event text not null,
  work_date date not null,
  company text not null default '',
  role text not null default '',
  place text not null default '',
  work_type text not null default 'Altro',
  start_time time,
  end_time time,
  hours numeric(8,2),
  agreed_amount numeric(12,2) not null default 0 check (agreed_amount >= 0),
  paid_amount numeric(12,2) not null default 0 check (paid_amount >= 0),
  payments jsonb not null default '[]'::jsonb,
  invoice_status text not null default 'no' check (invoice_status in ('no','yes','na')),
  invoice_number text not null default '',
  invoice_date date,
  due_date date,
  payment_date date,
  notes text not null default '',
  sports_data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.expenses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  description text not null,
  expense_date date not null,
  category text not null default 'Altro',
  amount numeric(12,2) not null check (amount >= 0),
  kilometers numeric(10,2),
  related_work text not null default '',
  notes text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists public.companies (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  contact text not null default '',
  phone text not null default '',
  email text not null default '',
  address text not null default '',
  usual_rate numeric(12,2),
  notes text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists public.equipment (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  model text not null default '',
  serial text not null default '',
  purchase_date date,
  value numeric(12,2),
  warranty_until date,
  notes text not null default '',
  created_at timestamptz not null default now()
);

-- Migrazione sicura per installazioni che avevano già creato lo schema v0.5.
alter table public.work_entries add column if not exists payments jsonb not null default '[]'::jsonb;
alter table public.work_entries add column if not exists sports_data jsonb not null default '{}'::jsonb;

alter table public.profiles enable row level security;
alter table public.work_entries enable row level security;
alter table public.expenses enable row level security;
alter table public.companies enable row level security;
alter table public.equipment enable row level security;

drop policy if exists "profile owner only" on public.profiles;
create policy "profile owner only" on public.profiles for all
using (id = auth.uid()) with check (id = auth.uid());

drop policy if exists "work owner only" on public.work_entries;
create policy "work owner only" on public.work_entries for all
using (owner_id = auth.uid()) with check (owner_id = auth.uid());

drop policy if exists "expenses owner only" on public.expenses;
create policy "expenses owner only" on public.expenses for all
using (owner_id = auth.uid()) with check (owner_id = auth.uid());

drop policy if exists "companies owner only" on public.companies;
create policy "companies owner only" on public.companies for all
using (owner_id = auth.uid()) with check (owner_id = auth.uid());

drop policy if exists "equipment owner only" on public.equipment;
create policy "equipment owner only" on public.equipment for all
using (owner_id = auth.uid()) with check (owner_id = auth.uid());

-- Bucket privato: gli allegati non sono pubblici.
insert into storage.buckets (id, name, public)
values ('private-documents', 'private-documents', false)
on conflict (id) do update set public = false;

drop policy if exists "private docs select own folder" on storage.objects;
create policy "private docs select own folder" on storage.objects for select to authenticated
using (bucket_id = 'private-documents' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "private docs insert own folder" on storage.objects;
create policy "private docs insert own folder" on storage.objects for insert to authenticated
with check (bucket_id = 'private-documents' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "private docs update own folder" on storage.objects;
create policy "private docs update own folder" on storage.objects for update to authenticated
using (bucket_id = 'private-documents' and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'private-documents' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "private docs delete own folder" on storage.objects;
create policy "private docs delete own folder" on storage.objects for delete to authenticated
using (bucket_id = 'private-documents' and (storage.foldername(name))[1] = auth.uid()::text);
