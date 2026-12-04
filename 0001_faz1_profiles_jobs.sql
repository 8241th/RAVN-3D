-- RAVN Faz 1: profiles + jobs, RLS, realtime
-- Giriş modeli: kullanıcı adı + PIN -> Supabase Auth (e-posta: <kullanici>@ravn.local, parola: ravn-<PIN>)

create type public.kullanici_rolu as enum ('yonetici', 'operator');

create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  kullanici_adi text not null unique check (kullanici_adi = lower(kullanici_adi)),
  ad_soyad text not null default '',
  rol public.kullanici_rolu not null default 'operator',
  created_at timestamptz not null default now()
);

create table public.jobs (
  id uuid primary key default gen_random_uuid(),
  musteri text not null,
  baslik text not null,
  durum text not null default 'taslak'
    check (durum in ('taslak', 'teklif', 'onay', 'uretim', 'teslim')),
  tasarim jsonb not null default '{}'::jsonb,
  olusturan uuid not null default auth.uid() references public.profiles (id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index jobs_updated_at_idx on public.jobs (updated_at desc);
create index jobs_olusturan_idx on public.jobs (olusturan);

-- updated_at tetikleyicisi
create function public.jobs_touch() returns trigger
language plpgsql set search_path = '' as $$
begin
  new.updated_at = now();
  return new;
end $$;

create trigger jobs_touch_trg before update on public.jobs
  for each row execute function public.jobs_touch();

-- Yönetici kontrolü: RLS özyinelemesini önlemek için exposed olmayan şemada
create schema if not exists private;
revoke all on schema private from public, anon;
grant usage on schema private to authenticated;

create function private.yonetici_mi() returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from public.profiles
    where id = (select auth.uid()) and rol = 'yonetici'
  );
$$;
revoke all on function private.yonetici_mi() from public, anon;
grant execute on function private.yonetici_mi() to authenticated;

-- RLS
alter table public.profiles enable row level security;
alter table public.jobs enable row level security;

revoke all on public.profiles, public.jobs from anon;
grant select, insert, update, delete on public.profiles, public.jobs to authenticated;

-- profiles: herkes kendi satırını, yönetici hepsini görür; değişiklik sadece yönetici
create policy profiles_select on public.profiles for select to authenticated
  using (id = (select auth.uid()) or (select private.yonetici_mi()));
create policy profiles_insert on public.profiles for insert to authenticated
  with check ((select private.yonetici_mi()));
create policy profiles_update on public.profiles for update to authenticated
  using ((select private.yonetici_mi())) with check ((select private.yonetici_mi()));
create policy profiles_delete on public.profiles for delete to authenticated
  using ((select private.yonetici_mi()));

-- jobs: atölye personeli tüm işleri görür/ekler/günceller; silme sadece yönetici
create policy jobs_select on public.jobs for select to authenticated
  using (exists (select 1 from public.profiles p where p.id = (select auth.uid())));
create policy jobs_insert on public.jobs for insert to authenticated
  with check (olusturan = (select auth.uid()));
create policy jobs_update on public.jobs for update to authenticated
  using (exists (select 1 from public.profiles p where p.id = (select auth.uid())))
  with check (exists (select 1 from public.profiles p where p.id = (select auth.uid())));
create policy jobs_delete on public.jobs for delete to authenticated
  using ((select private.yonetici_mi()));

-- Cihazlar arası anlık senkron
alter publication supabase_realtime add table public.jobs;
