-- Ratul Portfolio schema chunk 2/8 - run in order
create table if not exists public.site_settings (
  id                  smallint primary key check (id = 1),
  headline            text not null default 'I AM RATUL',
  headline_bn         text,
  subheadline         text not null default '',
  subheadline_bn      text,
  availability_text   text not null default 'Available for new projects',
  availability_text_bn text,
  is_available        boolean not null default true,
  stat_projects       text not null default '9',
  stat_commitment     text not null default '100%',
  stat_ordering       text not null default 'COD',
  whatsapp            text not null default '+8801973925871',
  linkedin            text not null default 'https://www.linkedin.com/in/ratulriyanweb',
  is_published        boolean not null default true,
  created_at          timestamptz not null default now(),
  updated_at          timestamptz not null default now()
);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = public, pg_temp
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists trg_admin_users_updated_at on public.admin_users;

create trigger trg_admin_users_updated_at
  before update on public.admin_users
  for each row execute function public.set_updated_at();

drop trigger if exists trg_reviews_updated_at on public.reviews;

create trigger trg_reviews_updated_at
  before update on public.reviews
  for each row execute function public.set_updated_at();

drop trigger if exists trg_projects_updated_at on public.projects;

create trigger trg_projects_updated_at
  before update on public.projects
  for each row execute function public.set_updated_at();

drop trigger if exists trg_pricing_plans_updated_at on public.pricing_plans;

create trigger trg_pricing_plans_updated_at
  before update on public.pricing_plans
  for each row execute function public.set_updated_at();

drop trigger if exists trg_faqs_updated_at on public.faqs;

create trigger trg_faqs_updated_at
  before update on public.faqs
  for each row execute function public.set_updated_at();

drop trigger if exists trg_site_settings_updated_at on public.site_settings;

create trigger trg_site_settings_updated_at
  before update on public.site_settings
  for each row execute function public.set_updated_at();

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1
    from public.admin_users a
    where a.is_active
      and a.email = lower(coalesce(auth.jwt() ->> 'email', ''))
  );
$$;

revoke all on function public.is_admin() from public;

grant execute on function public.is_admin() to anon, authenticated;

alter table public.admin_users   enable row level security;

alter table public.reviews       enable row level security;

alter table public.projects      enable row level security;

alter table public.pricing_plans enable row level security;

alter table public.faqs          enable row level security;

alter table public.site_settings enable row level security;

drop policy if exists reviews_public_select on public.reviews;

create policy reviews_public_select on public.reviews
  for select to anon, authenticated
  using (is_published);

drop policy if exists projects_public_select on public.projects;

create policy projects_public_select on public.projects
  for select to anon, authenticated
  using (is_published);

drop policy if exists pricing_plans_public_select on public.pricing_plans;

create policy pricing_plans_public_select on public.pricing_plans
  for select to anon, authenticated
  using (is_published);

drop policy if exists faqs_public_select on public.faqs;
