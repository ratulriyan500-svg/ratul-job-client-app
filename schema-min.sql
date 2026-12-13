
begin;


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
create policy faqs_public_select on public.faqs
  for select to anon, authenticated
  using (is_published);

drop policy if exists site_settings_public_select on public.site_settings;
create policy site_settings_public_select on public.site_settings
  for select to anon, authenticated
  using (is_published);

drop policy if exists reviews_admin_all on public.reviews;
create policy reviews_admin_all on public.reviews
  for all to authenticated
  using (public.is_admin())
  with check (public.is_admin());

drop policy if exists projects_admin_all on public.projects;
create policy projects_admin_all on public.projects
  for all to authenticated
  using (public.is_admin())
  with check (public.is_admin());

drop policy if exists pricing_plans_admin_all on public.pricing_plans;
create policy pricing_plans_admin_all on public.pricing_plans
  for all to authenticated
  using (public.is_admin())
  with check (public.is_admin());

drop policy if exists faqs_admin_all on public.faqs;
create policy faqs_admin_all on public.faqs
  for all to authenticated
  using (public.is_admin())
  with check (public.is_admin());

drop policy if exists site_settings_admin_all on public.site_settings;
create policy site_settings_admin_all on public.site_settings
  for all to authenticated
  using (public.is_admin())
  with check (public.is_admin());

drop policy if exists admin_users_admin_all on public.admin_users;
create policy admin_users_admin_all on public.admin_users
  for all to authenticated
  using (public.is_admin())
  with check (public.is_admin());

revoke all on public.admin_users, public.reviews, public.projects,
              public.pricing_plans, public.faqs, public.site_settings
  from anon, authenticated;

grant select on public.reviews, public.projects, public.pricing_plans,
                public.faqs, public.site_settings
  to anon, authenticated;

grant insert, update, delete on public.reviews, public.projects,
                public.pricing_plans, public.faqs, public.site_settings
  to authenticated;

grant select, insert, update, delete on public.admin_users to authenticated;


create index if not exists idx_reviews_published_sort
  on public.reviews (sort_order, created_at) where is_published;
create index if not exists idx_reviews_sort
  on public.reviews (sort_order, created_at);

create index if not exists idx_projects_published_sort
  on public.projects (sort_order, created_at) where is_published;
create index if not exists idx_projects_sort
  on public.projects (sort_order, created_at);

create index if not exists idx_pricing_plans_published_sort
  on public.pricing_plans (sort_order, created_at) where is_published;
create index if not exists idx_pricing_plans_sort
  on public.pricing_plans (sort_order, created_at);

create index if not exists idx_faqs_published_sort
  on public.faqs (sort_order, created_at) where is_published;
create index if not exists idx_faqs_sort
  on public.faqs (sort_order, created_at);

create index if not exists idx_admin_users_active
  on public.admin_users (email) where is_active;


insert into public.reviews (id, name, role, stars, body, is_demo, is_published, sort_order) values
  ('10000000-0000-4000-8000-000000000001', 'Sarah Johnson',  'Product Manager',    5,
   'This component library has transformed our development workflow. Highly recommended!', true, true, 1),
  ('10000000-0000-4000-8000-000000000002', 'Mike Chen',      'Frontend Developer', 5,
   'Clean, modern, and incredibly easy to use. Perfect for our React projects.', true, true, 2),
  ('10000000-0000-4000-8000-000000000003', 'Emily Davis',    'UI Designer',        5,
   'The design system is consistent and beautiful. Love the attention to detail.', true, true, 3),
  ('10000000-0000-4000-8000-000000000004', 'Alex Rodriguez', 'Tech Lead',          5,
   'Excellent documentation and great community support. A must-have toolkit.', true, true, 4)
on conflict (id) do nothing;

insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values
  ('20000000-0000-4000-8000-000000000001', 'mulk', 'MULK Clothing', 'Menswear E-commerce', 'পুরুষদের পোশাকের ই-কমার্স',
   'Premium menswear e-commerce site for a Sylhet fashion brand — product browsing, categories and WhatsApp ordering.',
   'সিলেটের ফ্যাশন ব্র্যান্ডের জন্য প্রিমিয়াম পোশাকের ই-কমার্স সাইট — পণ্য, ক্যাটাগরি ও হোয়াটসঅ্যাপ অর্ডারসহ।',
   'https://mulk-clothing-premium.vercel.app/', 'mulk',
   array['E-commerce','WhatsApp Order','Mobile-first'], true, 1),
  ('20000000-0000-4000-8000-000000000002', 'furqan', 'Furqan Shop', 'Panjabi E-commerce', 'পাঞ্জাবি ই-কমার্স',
   'Elegant panjabi shop with a premium editorial look, collection browsing and one-tap WhatsApp ordering.',
   'প্রিমিয়াম লুকের মার্জিত পাঞ্জাবির দোকান — কালেকশন ব্রাউজিং ও এক ট্যাপে হোয়াটসঅ্যাপ অর্ডার।',
   'https://furqanshop.netlify.app/', 'furqan',
   array['Panjabi','Premium Design','COD'], true, 2),
  ('20000000-0000-4000-8000-000000000003', 'safar', 'Safar Panjabi', 'Panjabi E-commerce', 'পাঞ্জাবি ই-কমার্স',
   'Soft, refined panjabi store with category shopping and a calm, brand-first mobile experience.',
   'নরম ও পরিশীলিত পাঞ্জাবি স্টোর — ক্যাটাগরি শপিং ও ব্র্যান্ড-কেন্দ্রিক মোবাইল অভিজ্ঞতা।',
   'https://safarpanjabi.netlify.app/', 'safar',
   array['Panjabi','Categories','Mobile-first'], true, 3),
  ('20000000-0000-4000-8000-000000000004', 'glamvish', 'Glamvish', 'Beauty & Skincare', 'বিউটি ও স্কিনকেয়ার',
   '', null, 'https://glamvishshop.netlify.app/', 'glamvish', '{}', true, 4),
  ('20000000-0000-4000-8000-000000000005', 'floriza', 'Floriza', 'Three-Piece Fashion', 'থ্রি-পিস ফ্যাশন',
   '', null, 'https://florizaclothest.netlify.app/', 'floriza', '{}', true, 5),
  ('20000000-0000-4000-8000-000000000006', 'rose', 'Rose Reverence', 'Perfume Shop', 'পারফিউম শপ',
   '', null, 'https://roserevershop.netlify.app/', 'rose', '{}', true, 6),
  ('20000000-0000-4000-8000-000000000007', 'alhamdulillah', 'Alhamdulillah by Food', 'Organic Food', 'অর্গানিক খাবার',
   '', null, 'https://alhamdulillahbyfood.netlify.app/', 'alhamdulillah', '{}', true, 7),
  ('20000000-0000-4000-8000-000000000008', 'adhora', 'Adhora Food', 'Organic Food', 'অর্গানিক খাবার',
   '', null, 'https://adhorafood.netlify.app/', 'adhora', '{}', true, 8),
  ('20000000-0000-4000-8000-000000000009', 'libas', 'Libas Panjabi', 'Panjabi E-commerce', 'পাঞ্জাবি ই-কমার্স',
   '', null, 'https://libas-punjabi.netlify.app/', 'libas', '{}', true, 9)
on conflict (id) do nothing;

insert into public.pricing_plans
  (id, slug, name, name_bn, price_amount, price_prefix, price_prefix_bn, price_label, price_label_bn,
   currency, period, period_label, period_label_bn, description, description_bn,
   features, features_bn, cta_label, cta_label_bn, is_featured, is_published, sort_order) values
  ('30000000-0000-4000-8000-000000000001', 'landing-page', 'Landing Page', 'ল্যান্ডিং পেজ',
   99, 'from', 'শুরু', null, null, 'USD', 'one-time',
   'One-time · no monthly fee', 'একবারের পেমেন্ট · মাসিক ফি নেই',
   'A focused one-page site that turns visitors into orders.',
   'এক পেজের ফোকাসড সাইট, যা ভিজিটরকে অর্ডারে পরিণত করে।',
   array['Premium mobile-first design','Product showcase with prices',
         'Order form + WhatsApp ordering','Cash on Delivery setup',
         'Live link, ready to share'],
   array['প্রিমিয়াম মোবাইল-ফার্স্ট ডিজাইন','দামসহ পণ্যের প্রদর্শনী',
         'অর্ডার ফর্ম + হোয়াটসঅ্যাপ অর্ডার','ক্যাশ অন ডেলিভারি সেটআপ',
         'শেয়ার করার মতো লাইভ লিংক'],
   'Start with a landing page', 'ল্যান্ডিং পেজ দিয়ে শুরু করুন', false, true, 1),
  ('30000000-0000-4000-8000-000000000002', 'full-ecommerce', 'Full E-commerce Website', 'সম্পূর্ণ ই-কমার্স ওয়েবসাইট',
   249, 'from', 'শুরু', null, null, 'USD', 'one-time',
   'One-time · no monthly fee', 'একবারের পেমেন্ট · মাসিক ফি নেই',
   'A complete online shop — products, cart and checkout, built around your brand.',
   'সম্পূর্ণ অনলাইন দোকান — পণ্য, কার্ট ও চেকআউট, আপনার ব্র্যান্ড অনুযায়ী তৈরি।',
   array['Everything in Landing Page','Full product catalog & categories',
         'Cart, checkout & coupon codes','bKash / Nagad + COD payments',
         'Custom design for your brand'],
   array['ল্যান্ডিং পেজের সবকিছু','সম্পূর্ণ পণ্য তালিকা ও ক্যাটাগরি',
         'কার্ট, চেকআউট ও কুপন কোড','বিকাশ / নগদ + ক্যাশ অন ডেলিভারি',
         'আপনার ব্র্যান্ডের জন্য কাস্টম ডিজাইন'],
   'Build my full shop', 'আমার সম্পূর্ণ দোকান তৈরি করুন', true, true, 2),
  ('30000000-0000-4000-8000-000000000003', 'custom', 'Custom Project', 'কাস্টম প্রজেক্ট',
   null, 'let''s', 'চলুন', 'Talk', 'কথা বলি', 'USD', 'tailored quote',
   'Quote after a short chat', 'ছোট আলোচনার পর মূল্য',
   'Something bigger or different? Tell me the idea — I will shape the right build and price for it.',
   'আরো বড় বা আলাদা কিছু? আইডিয়াটা বলুন — সঠিক বিল্ড আর মূল্য সাজিয়ে দেব।',
   array['Custom features & sections','Premium motion & interactions',
         'Booking, forms or special flows','Clear quote before we start',
         'Direct chat with me'],
   array['কাস্টম ফিচার ও সেকশন','প্রিমিয়াম মোশন ও ইন্টারঅ্যাকশন',
         'বুকিং, ফর্ম বা বিশেষ ফ্লো','শুরুর আগেই পরিষ্কার মূল্য',
         'সরাসরি আমার সঙ্গে চ্যাট'],
   'Ask for a custom quote', 'কাস্টম মূল্য জানুন', false, true, 3)
on conflict (id) do nothing;

insert into public.faqs (id, question, question_bn, answer, answer_bn, is_published, sort_order) values
  ('40000000-0000-4000-8000-000000000001',
   'How long will my website take?', 'আমার ওয়েবসাইট তৈরি হতে কতদিন লাগবে?',
   'It depends on the number of products and features. Before work starts, we agree the scope and timeline clearly — so there are no surprises later.',
   'পণ্যের সংখ্যা ও ফিচারের উপর নির্ভর করে। কাজ শুরুর আগেই স্কোপ ও সময়সীমা পরিষ্কারভাবে ঠিক করা হবে — পরে কোনো চমক থাকবে না।',
   true, 1),
  ('40000000-0000-4000-8000-000000000002',
   'What does it cost?', 'খরচ কত হবে?',
   'Landing pages start from $99 and full e-commerce websites from $249. The final quote depends on your shop size and features, and is confirmed before work begins.',
   'ল্যান্ডিং পেজ শুরু $99 থেকে এবং পূর্ণ ই-কমার্স ওয়েবসাইট শুরু $249 থেকে। চূড়ান্ত মূল্য দোকানের আকার ও ফিচারের উপর নির্ভর করে এবং কাজ শুরুর আগেই নিশ্চিত করা হয়।',
   true, 2),
  ('40000000-0000-4000-8000-000000000003',
   'Will the domain and website be mine?', 'ডোমেইন ও ওয়েবসাইট কি আমারই থাকবে?',
   'Yes — ownership and access are part of the plan from the start. We agree where the domain and hosting will live, and you receive the important access details at handover.',
   'হ্যাঁ — মালিকানা ও অ্যাক্সেস শুরু থেকেই পরিকল্পনার অংশ। ডোমেইন ও হোস্টিং কোথায় থাকবে তা আগে ঠিক করা হয় এবং হস্তান্তরের সময় গুরুত্বপূর্ণ অ্যাক্সেসের বিবরণ আপনি পাবেন।',
   true, 3),
  ('40000000-0000-4000-8000-000000000004',
   'Can customers pay with COD, bKash or Nagad?', 'কাস্টমার কি COD, বিকাশ বা নগদে পেমেন্ট করতে পারবে?',
   'Yes. The order flow can include Cash on Delivery, bKash/Nagad advance payment with transaction ID, and a WhatsApp order message with the customer details already written.',
   'হ্যাঁ। অর্ডার ফ্লোতে ক্যাশ অন ডেলিভারি, ট্রানজ্যাকশন আইডিসহ বিকাশ/নগদ অগ্রিম পেমেন্ট এবং কাস্টমারের বিবরণসহ হোয়াটসঅ্যাপ অর্ডার মেসেজ থাকতে পারে।',
   true, 4),
  ('40000000-0000-4000-8000-000000000005',
   'What do you need from me to start?', 'শুরু করতে আমার কাছ থেকে কী লাগবে?',
   'Your shop name, product photos and prices, delivery areas and charges, and your WhatsApp/payment numbers. If something is missing, we make a simple list together first.',
   'দোকানের নাম, পণ্যের ছবি ও দাম, ডেলিভারি এলাকা ও চার্জ এবং হোয়াটসঅ্যাপ/পেমেন্ট নম্বর। কিছু বাকি থাকলে আগে একসঙ্গে সহজ একটি তালিকা তৈরি করবো।',
   true, 5)
on conflict (id) do nothing;

insert into public.site_settings
  (id, headline, headline_bn, subheadline, subheadline_bn,
   availability_text, availability_text_bn, is_available,
   stat_projects, stat_commitment, stat_ordering, whatsapp, linkedin, is_published) values
  (1, 'I AM RATUL', 'আমি রাতুল',
   'I build premium e-commerce websites and landing pages for Bangladeshi brands — mobile-first, with Cash on Delivery, bKash/Nagad and WhatsApp ordering built in.',
   'আমি বাংলাদেশি ব্র্যান্ডের জন্য প্রিমিয়াম ই-কমার্স ওয়েবসাইট ও ল্যান্ডিং পেজ তৈরি করি — মোবাইল-ফার্স্ট ডিজাইন, ক্যাশ অন ডেলিভারি, বিকাশ/নগদ ও হোয়াটসঅ্যাপ অর্ডারসহ।',
   'Available for new projects', 'নতুন প্রজেক্টের জন্য উপলব্ধ', true,
   '9', '100%', 'COD', '+8801973925871',
   'https://www.linkedin.com/in/ratulriyanweb', true)
on conflict (id) do nothing;

commit;
