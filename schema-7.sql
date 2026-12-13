-- Ratul Portfolio schema chunk 7/8 - run in order
insert into public.faqs (id, question, question_bn, answer, answer_bn, is_published, sort_order) values ('40000000-0000-4000-8000-000000000001',
   'How long will my website take?', 'আমার ওয়েবসাইট তৈরি হতে কতদিন লাগবে?',
   'It depends on the number of products and features. Before work starts, we agree the scope and timeline clearly — so there are no surprises later.',
   'পণ্যের সংখ্যা ও ফিচারের উপর নির্ভর করে। কাজ শুরুর আগেই স্কোপ ও সময়সীমা পরিষ্কারভাবে ঠিক করা হবে — পরে কোনো চমক থাকবে না।',
   true, 1) on conflict (id) do nothing;

insert into public.faqs (id, question, question_bn, answer, answer_bn, is_published, sort_order) values ('40000000-0000-4000-8000-000000000002',
   'What does it cost?', 'খরচ কত হবে?',
   'Landing pages start from $99 and full e-commerce websites from $249. The final quote depends on your shop size and features, and is confirmed before work begins.',
   'ল্যান্ডিং পেজ শুরু $99 থেকে এবং পূর্ণ ই-কমার্স ওয়েবসাইট শুরু $249 থেকে। চূড়ান্ত মূল্য দোকানের আকার ও ফিচারের উপর নির্ভর করে এবং কাজ শুরুর আগেই নিশ্চিত করা হয়।',
   true, 2) on conflict (id) do nothing;

insert into public.faqs (id, question, question_bn, answer, answer_bn, is_published, sort_order) values ('40000000-0000-4000-8000-000000000003',
   'Will the domain and website be mine?', 'ডোমেইন ও ওয়েবসাইট কি আমারই থাকবে?',
   'Yes — ownership and access are part of the plan from the start. We agree where the domain and hosting will live, and you receive the important access details at handover.',
   'হ্যাঁ — মালিকানা ও অ্যাক্সেস শুরু থেকেই পরিকল্পনার অংশ। ডোমেইন ও হোস্টিং কোথায় থাকবে তা আগে ঠিক করা হয় এবং হস্তান্তরের সময় গুরুত্বপূর্ণ অ্যাক্সেসের বিবরণ আপনি পাবেন।',
   true, 3) on conflict (id) do nothing;

insert into public.faqs (id, question, question_bn, answer, answer_bn, is_published, sort_order) values ('40000000-0000-4000-8000-000000000004',
   'Can customers pay with COD, bKash or Nagad?', 'কাস্টমার কি COD, বিকাশ বা নগদে পেমেন্ট করতে পারবে?',
   'Yes. The order flow can include Cash on Delivery, bKash/Nagad advance payment with transaction ID, and a WhatsApp order message with the customer details already written.',
   'হ্যাঁ। অর্ডার ফ্লোতে ক্যাশ অন ডেলিভারি, ট্রানজ্যাকশন আইডিসহ বিকাশ/নগদ অগ্রিম পেমেন্ট এবং কাস্টমারের বিবরণসহ হোয়াটসঅ্যাপ অর্ডার মেসেজ থাকতে পারে।',
   true, 4) on conflict (id) do nothing;
