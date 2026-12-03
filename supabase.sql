-- =====================================================================
--  EDIT MY LIFE — tabelle Supabase
--  Supabase → SQL Editor → New query → incolla tutto → Run
--  Puoi usare lo stesso progetto Supabase di DragonGym/PinguGym:
--  le tabelle hanno il prefisso eml_ e non toccano le altre app.
-- =====================================================================

create table if not exists public.eml_settings (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz default now()
);

create table if not exists public.eml_months (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  month text not null,                 -- formato 'AAAA-MM'
  salary numeric(10,2) not null default 0,
  created_at timestamptz default now(),
  unique (user_id, month)
);

create table if not exists public.eml_fixed_expenses (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  description text not null,
  amount numeric(10,2) not null,
  day_of_month int check (day_of_month between 1 and 31),
  active boolean not null default true,
  created_at timestamptz default now()
);

create table if not exists public.eml_expenses (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  description text not null,
  amount numeric(10,2) not null,
  category text not null default 'varie',   -- spesa | benzina | varie | sfizi
  date date not null default current_date,
  created_at timestamptz default now()
);
create index if not exists eml_expenses_user_date on public.eml_expenses (user_id, date);

create table if not exists public.eml_events (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  title text not null,
  date date not null,
  time text,                               -- 'HH:MM' oppure null = tutto il giorno
  recurrence text not null default 'none', -- none | weekly | monthly
  remind_minutes int,                      -- null = nessun avviso
  notes text,
  created_at timestamptz default now()
);

create table if not exists public.eml_voice_notes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  text text,
  duration int,
  audio_path text,
  created_at timestamptz default now()
);

-- Sicurezza: ognuno vede e modifica solo i propri dati
do $$
declare t text;
begin
  foreach t in array array['eml_settings','eml_months','eml_fixed_expenses','eml_expenses','eml_events','eml_voice_notes'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('drop policy if exists "own rows" on public.%I', t);
    execute format('create policy "own rows" on public.%I for all using (auth.uid() = user_id) with check (auth.uid() = user_id)', t);
  end loop;
end $$;

-- Archivio privato per gli audio degli appunti vocali
insert into storage.buckets (id, name, public) values ('eml-voice', 'eml-voice', false)
on conflict (id) do nothing;

drop policy if exists "eml voice own files" on storage.objects;
create policy "eml voice own files" on storage.objects for all
  using (bucket_id = 'eml-voice' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'eml-voice' and (storage.foldername(name))[1] = auth.uid()::text);
