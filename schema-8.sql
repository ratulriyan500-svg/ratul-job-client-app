-- Ratul Portfolio schema chunk 8/8 - run in order
insert into public.faqs (id, question, question_bn, answer, answer_bn, is_published, sort_order) values ('40000000-0000-4000-8000-000000000005',
   'What do you need from me to start?', 'শুরু করতে আমার কাছ থেকে কী লাগবে?',
   'Your shop name, product photos and prices, delivery areas and charges, and your WhatsApp/payment numbers. If something is missing, we make a simple list together first.',
   'দোকানের নাম, পণ্যের ছবি ও দাম, ডেলিভারি এলাকা ও চার্জ এবং হোয়াটসঅ্যাপ/পেমেন্ট নম্বর। কিছু বাকি থাকলে আগে একসঙ্গে সহজ একটি তালিকা তৈরি করবো।',
   true, 5) on conflict (id) do nothing;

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
