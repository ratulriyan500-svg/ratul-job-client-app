-- Ratul Portfolio schema chunk 1/8 - run in order
drop table if exists public.site_settings cascade;

drop table if exists public.faqs cascade;

drop table if exists public.pricing_plans cascade;

drop table if exists public.projects cascade;

drop table if exists public.reviews cascade;

drop table if exists public.admin_users cascade;

drop function if exists public.is_admin() cascade;

drop function if exists public.set_updated_at() cascade;

create table if not exists public.admin_users (
  email      text primary key
             check (email = lower(btrim(email)) and position('@' in email) > 1),
  is_active  boolean not null default true,
  note       text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.reviews (
  id           uuid primary key default gen_random_uuid(),
  name         text not null check (btrim(name) <> ''),
  role         text not null default '',
  role_bn      text,
  stars        smallint not null default 5 check (stars between 1 and 5),
  body         text not null default '',
  body_bn      text,
  is_demo      boolean not null default true,
  is_published boolean not null default true,
  sort_order   integer not null default 0,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now()
);

create table if not exists public.projects (
  id             uuid primary key default gen_random_uuid(),
  slug           text unique,
  name           text not null check (btrim(name) <> ''),
  category       text not null default '',
  category_bn    text,
  description    text not null default '',
  description_bn text,
  link           text not null default '',
  image_key      text,   -- key into the portfolio's built-in IMGS map (e.g. 'mulk')
  image_url      text,   -- optional external https image; wins over image_key
  tags           text[] not null default '{}',
  is_published   boolean not null default true,
  is_live        boolean generated always as (is_published) stored,
  sort_order     integer not null default 0,
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now()
);

create table if not exists public.pricing_plans (
  id              uuid primary key default gen_random_uuid(),
  slug            text unique,
  name            text not null check (btrim(name) <> ''),
  name_bn         text,
  price_amount    numeric(10,2) check (price_amount is null or price_amount >= 0),
  price_prefix    text not null default 'from',
  price_prefix_bn text,
  price_label     text,
  price_label_bn  text,
  currency        text not null default 'USD',
  period          text not null default 'one-time',
  period_label    text not null default 'One-time · no monthly fee',
  period_label_bn text,
  description     text not null default '',
  description_bn  text,
  features        text[] not null default '{}',
  features_bn     text[] not null default '{}',
  cta_label       text not null default '',
  cta_label_bn    text,
  is_featured     boolean not null default false,
  is_published    boolean not null default true,
  sort_order      integer not null default 0,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now()
);

create table if not exists public.faqs (
  id           uuid primary key default gen_random_uuid(),
  question     text not null check (btrim(question) <> ''),
  question_bn  text,
  answer       text not null default '',
  answer_bn    text,
  is_published boolean not null default true,
  sort_order   integer not null default 0,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now()
);
