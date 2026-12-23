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
  meta       integer not null default 150 check (meta between 10 and 2000),
  meta_agua  integer not null default 2000 check (meta_agua between 500 and 8000)
);
alter table public.perfiles add column if not exists meta_agua integer not null default 2000 check (meta_agua between 500 and 8000);

create table if not exists public.hidratacion (
  user_id  uuid not null default auth.uid() references auth.users on delete cascade,
  dia      date not null,
  ml       integer not null default 0 check (ml between 0 and 20000),
  primary key (user_id, dia)
);

-- Cada persona solo ve y cambia sus propias filas.
alter table public.sesiones enable row level security;
alter table public.perfiles enable row level security;
alter table public.hidratacion enable row level security;

drop policy if exists "sesiones propias" on public.sesiones;
create policy "sesiones propias" on public.sesiones
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "perfil propio" on public.perfiles;
create policy "perfil propio" on public.perfiles
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "hidratacion propia" on public.hidratacion;
create policy "hidratacion propia" on public.hidratacion
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
