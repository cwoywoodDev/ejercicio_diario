-- Ejercicio diario: tablas y reglas de acceso para Supabase.
-- Pégalo en Supabase → SQL Editor → New query → Run.

create table if not exists public.sesiones (
  id          text primary key,
  user_id     uuid not null default auth.uid() references auth.users on delete cascade,
  dia         date not null,
  tipo        text not null,
  nombre      text not null default '',
  minutos     integer not null check (minutos between 1 and 600),
  intensidad  smallint not null check (intensidad between 1 and 3),
  rep         text not null default '',
  nota        text not null default '',
  creada      bigint,
  segundos    integer check (segundos >= 0),
  updated_at  timestamptz not null default now()
);
-- Si ya habías creado la tabla antes, añade las columnas nuevas:
alter table public.sesiones add column if not exists nombre text not null default '';
alter table public.sesiones add column if not exists segundos integer check (segundos >= 0);

create index if not exists sesiones_user_dia on public.sesiones (user_id, dia);

create table if not exists public.perfiles (
  user_id  uuid primary key default auth.uid() references auth.users on delete cascade,
  meta     integer not null default 150 check (meta between 10 and 2000)
);

-- Cada persona solo ve y cambia sus propias filas.
alter table public.sesiones enable row level security;
alter table public.perfiles enable row level security;

create policy "sesiones propias" on public.sesiones
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "perfil propio" on public.perfiles
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
