-- Ratul Portfolio schema chunk 6/8 - run in order
insert into public.pricing_plans
  (id, slug, name, name_bn, price_amount, price_prefix, price_prefix_bn, price_label, price_label_bn,
   currency, period, period_label, period_label_bn, description, description_bn,
   features, features_bn, cta_label, cta_label_bn, is_featured, is_published, sort_order) values ('30000000-0000-4000-8000-000000000002', 'full-ecommerce', 'Full E-commerce Website', 'সম্পূর্ণ ই-কমার্স ওয়েবসাইট',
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
   'Build my full shop', 'আমার সম্পূর্ণ দোকান তৈরি করুন', true, true, 2) on conflict (id) do nothing;

insert into public.pricing_plans
  (id, slug, name, name_bn, price_amount, price_prefix, price_prefix_bn, price_label, price_label_bn,
   currency, period, period_label, period_label_bn, description, description_bn,
   features, features_bn, cta_label, cta_label_bn, is_featured, is_published, sort_order) values ('30000000-0000-4000-8000-000000000003', 'custom', 'Custom Project', 'কাস্টম প্রজেক্ট',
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
   'Ask for a custom quote', 'কাস্টম মূল্য জানুন', false, true, 3) on conflict (id) do nothing;
