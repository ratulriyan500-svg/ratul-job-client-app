-- Ratul Portfolio schema chunk 5/8 - run in order
insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values ('20000000-0000-4000-8000-000000000005', 'floriza', 'Floriza', 'Three-Piece Fashion', 'থ্রি-পিস ফ্যাশন',
   '', null, 'https://florizaclothest.netlify.app/', 'floriza', '{}', true, 5) on conflict (id) do nothing;

insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values ('20000000-0000-4000-8000-000000000006', 'rose', 'Rose Reverence', 'Perfume Shop', 'পারফিউম শপ',
   '', null, 'https://roserevershop.netlify.app/', 'rose', '{}', true, 6) on conflict (id) do nothing;

insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values ('20000000-0000-4000-8000-000000000007', 'alhamdulillah', 'Alhamdulillah by Food', 'Organic Food', 'অর্গানিক খাবার',
   '', null, 'https://alhamdulillahbyfood.netlify.app/', 'alhamdulillah', '{}', true, 7) on conflict (id) do nothing;

insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values ('20000000-0000-4000-8000-000000000008', 'adhora', 'Adhora Food', 'Organic Food', 'অর্গানিক খাবার',
   '', null, 'https://adhorafood.netlify.app/', 'adhora', '{}', true, 8) on conflict (id) do nothing;

insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values ('20000000-0000-4000-8000-000000000009', 'libas', 'Libas Panjabi', 'Panjabi E-commerce', 'পাঞ্জাবি ই-কমার্স',
   '', null, 'https://libas-punjabi.netlify.app/', 'libas', '{}', true, 9) on conflict (id) do nothing;

insert into public.pricing_plans
  (id, slug, name, name_bn, price_amount, price_prefix, price_prefix_bn, price_label, price_label_bn,
   currency, period, period_label, period_label_bn, description, description_bn,
   features, features_bn, cta_label, cta_label_bn, is_featured, is_published, sort_order) values ('30000000-0000-4000-8000-000000000001', 'landing-page', 'Landing Page', 'ল্যান্ডিং পেজ',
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
   'Start with a landing page', 'ল্যান্ডিং পেজ দিয়ে শুরু করুন', false, true, 1) on conflict (id) do nothing;
