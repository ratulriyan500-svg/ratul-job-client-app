-- Ratul Portfolio schema chunk 4/8 - run in order
insert into public.reviews (id, name, role, stars, body, is_demo, is_published, sort_order) values ('10000000-0000-4000-8000-000000000003', 'Emily Davis',    'UI Designer',        5,
   'The design system is consistent and beautiful. Love the attention to detail.', true, true, 3) on conflict (id) do nothing;

insert into public.reviews (id, name, role, stars, body, is_demo, is_published, sort_order) values ('10000000-0000-4000-8000-000000000004', 'Alex Rodriguez', 'Tech Lead',          5,
   'Excellent documentation and great community support. A must-have toolkit.', true, true, 4) on conflict (id) do nothing;

insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values ('20000000-0000-4000-8000-000000000001', 'mulk', 'MULK Clothing', 'Menswear E-commerce', 'পুরুষদের পোশাকের ই-কমার্স',
   'Premium menswear e-commerce site for a Sylhet fashion brand — product browsing, categories and WhatsApp ordering.',
   'সিলেটের ফ্যাশন ব্র্যান্ডের জন্য প্রিমিয়াম পোশাকের ই-কমার্স সাইট — পণ্য, ক্যাটাগরি ও হোয়াটসঅ্যাপ অর্ডারসহ।',
   'https://mulk-clothing-premium.vercel.app/', 'mulk',
   array['E-commerce','WhatsApp Order','Mobile-first'], true, 1) on conflict (id) do nothing;

insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values ('20000000-0000-4000-8000-000000000002', 'furqan', 'Furqan Shop', 'Panjabi E-commerce', 'পাঞ্জাবি ই-কমার্স',
   'Elegant panjabi shop with a premium editorial look, collection browsing and one-tap WhatsApp ordering.',
   'প্রিমিয়াম লুকের মার্জিত পাঞ্জাবির দোকান — কালেকশন ব্রাউজিং ও এক ট্যাপে হোয়াটসঅ্যাপ অর্ডার।',
   'https://furqanshop.netlify.app/', 'furqan',
   array['Panjabi','Premium Design','COD'], true, 2) on conflict (id) do nothing;

insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values ('20000000-0000-4000-8000-000000000003', 'safar', 'Safar Panjabi', 'Panjabi E-commerce', 'পাঞ্জাবি ই-কমার্স',
   'Soft, refined panjabi store with category shopping and a calm, brand-first mobile experience.',
   'নরম ও পরিশীলিত পাঞ্জাবি স্টোর — ক্যাটাগরি শপিং ও ব্র্যান্ড-কেন্দ্রিক মোবাইল অভিজ্ঞতা।',
   'https://safarpanjabi.netlify.app/', 'safar',
   array['Panjabi','Categories','Mobile-first'], true, 3) on conflict (id) do nothing;

insert into public.projects
  (id, slug, name, category, category_bn, description, description_bn, link, image_key, tags, is_published, sort_order) values ('20000000-0000-4000-8000-000000000004', 'glamvish', 'Glamvish', 'Beauty & Skincare', 'বিউটি ও স্কিনকেয়ার',
   '', null, 'https://glamvishshop.netlify.app/', 'glamvish', '{}', true, 4) on conflict (id) do nothing;
