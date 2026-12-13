-- Ratul Portfolio schema chunk 3/8 - run in order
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

insert into public.reviews (id, name, role, stars, body, is_demo, is_published, sort_order) values ('10000000-0000-4000-8000-000000000001', 'Sarah Johnson',  'Product Manager',    5,
   'This component library has transformed our development workflow. Highly recommended!', true, true, 1) on conflict (id) do nothing;

insert into public.reviews (id, name, role, stars, body, is_demo, is_published, sort_order) values ('10000000-0000-4000-8000-000000000002', 'Mike Chen',      'Frontend Developer', 5,
   'Clean, modern, and incredibly easy to use. Perfect for our React projects.', true, true, 2) on conflict (id) do nothing;
