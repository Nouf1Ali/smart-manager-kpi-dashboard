-- ---------------------------------------------------------
-- ملف إدخال البيانات التجريبية الشاملة (Massive Demo Data Seed)
-- قم بنسخ هذا الكود ولصقه في Supabase SQL Editor لتعبئة الجداول
-- بمجموعة كبيرة من البيانات التجريبية لاختبار لوحات القيادة
-- ---------------------------------------------------------

-- 1. إضافة إعدادات الشركة
INSERT INTO company_settings (company_name, company_name_en, primary_color, secondary_color, accent_color, currency, enable_ai_assistant, enable_gamification) 
VALUES ('مجموعة بيتا للتقنية الحديثة', 'Beta Modern Tech Group', '#1E3A5F', '#2E86AB', '#28A745', 'SAR', true, true);

-- 2. الأقسام الإدارية (Departments)
-- نستخدم معرّفات UUID ثابتة لتسهيل الربط مع الجداول اللاحقة
INSERT INTO departments (id, name, name_en, budget) VALUES 
('11111111-1111-1111-1111-111111111111', 'تقنية المعلومات', 'Information Technology', 1500000),
('22222222-2222-2222-2222-222222222222', 'التسويق والمبيعات', 'Marketing & Sales', 850000),
('33333333-3333-3333-3333-333333333333', 'الموارد البشرية', 'Human Resources', 450000),
('44444444-4444-4444-4444-444444444444', 'الإدارة المالية', 'Finance', 600000),
('55555555-5555-5555-5555-555555555555', 'البحث والتطوير', 'Research & Development', 1200000),
('66666666-6666-6666-6666-666666666666', 'دعم العملاء', 'Customer Support', 350000);

-- 3. سجلات مؤشرات الأداء (KPI Records History) لـ 6 أشهر سابقة
-- هذه البيانات ستغذي الرسوم البيانية في تقارير CEO و Trends
INSERT INTO kpi_records (target_type, target_id, metric_name, metric_value, recorded_date) VALUES 
-- معدلات الإنجاز (Completion Rate)
('company', null, 'completion_rate', 62.00, '2025-10-01'),
('company', null, 'completion_rate', 65.50, '2025-11-01'),
('company', null, 'completion_rate', 68.20, '2025-12-01'),
('company', null, 'completion_rate', 73.10, '2026-01-01'),
('company', null, 'completion_rate', 75.80, '2026-02-01'),
('company', null, 'completion_rate', 78.50, '2026-03-01'),
-- التسليم في الوقت (On-time Delivery)
('company', null, 'on_time_delivery', 80.00, '2025-10-01'),
('company', null, 'on_time_delivery', 83.50, '2025-11-01'),
('company', null, 'on_time_delivery', 87.00, '2025-12-01'),
('company', null, 'on_time_delivery', 88.50, '2026-01-01'),
('company', null, 'on_time_delivery', 91.00, '2026-02-01'),
('company', null, 'on_time_delivery', 92.50, '2026-03-01'),
-- الإنفاق الشهري (Spending)
('company', null, 'spending', 580000, '2025-10-01'),
('company', null, 'spending', 650000, '2025-11-01'),
('company', null, 'spending', 610000, '2025-12-01'),
('company', null, 'spending', 740000, '2026-01-01'),
('company', null, 'spending', 700000, '2026-02-01'),
('company', null, 'spending', 780000, '2026-03-01'),
-- القيمة المحققة (Value Generated)
('company', null, 'value_generated', 1250000, '2025-10-01'),
('company', null, 'value_generated', 1480000, '2025-11-01'),
('company', null, 'value_generated', 1360000, '2025-12-01'),
('company', null, 'value_generated', 1740000, '2026-01-01'),
('company', null, 'value_generated', 1600000, '2026-02-01'),
('company', null, 'value_generated', 1800000, '2026-03-01');

-- 4. إشعارات وتنبيهات الذكاء الاصطناعي الاستباقية (AI Alerts)
INSERT INTO alerts (severity, icon, title_ar, title_en, msg_ar, msg_en, action_ar, action_en, alert_date) VALUES 
('critical', '🔴', 'تجاوز ميزانية تقنية المعلومات', 'IT Budget Exceeded Limit', 'انحراف بنسبة 15% في الإنفاق لمشروع الخوادم السحابية هذا الشهر. راجع النفقات فوراً.', '15% deviation in cloud server project spending. Immediate review advised.', 'مراجعة الميزانية', 'Review Budget', '2026-03-10'),
('high', '🟠', 'خطر احتراق وظيفي: فريق التطوير', 'Burnout Risk: Dev Team', 'متوسط ساعات العمل الأسبوعية لفريق الـ Backend يتجاوز 55 ساعة للأسبوع الثالث.', 'Backend team avg weekly hours exceeds 55 for the 3rd week.', 'إعادة هيكلة المهام', 'Re-assign Tasks', '2026-03-11'),
('medium', '🟡', 'تأخير متوقع: إطلاق التطبيق', 'Expected Delay: App Launch', 'معدل إنجاز المهام الحالي يشير إلى تأخر تسليم تطبيق الجوال 12 يوماً عن الموعد.', 'Task velocity indicates a 12-day delay for the mobile app deadline.', 'تعزيز الموارد', 'Boost Resources', '2026-03-09'),
('low', '🟢', 'أداء ممتاز لقسم المبيعات', 'Excellent Sales Performance', 'تجاوز قسم المبيعات الهدف الربعي بنسبة 22% قبل نهاية الربع.', 'Sales exceeded quarterly target by 22% before the quarter end.', 'إرسال تهنئة', 'Send Kudos', '2026-03-08'),
('low', '💡', 'فرصة تقليص تكاليف التراخيص', 'Software Licenses Cost Reduction', 'هناك 45 رخصة برمجيات غير مستخدمة منذ 3 أشهر بتكلفة 12,000 ريال.', '45 unused software licenses found over 3 months costing 12,000 SAR.', 'إلغاء التراخيص', 'Cancel Licenses', '2026-03-11'),
('info', 'ℹ️', 'تحديث سياسة الإجازات', 'Leave Policy Update', 'تم تحديث سياسة الإجازات السنوية، يُرجى مراجعة الدليل.', 'Annual leave policy updated, please review the handbook.', 'عرض الدليل', 'View Handbook', '2026-03-05'),
('medium', '🟡', 'انخفاض تفاعل الموظفين', 'Low Employee Engagement', 'لوحظ انخفاض في تفاعل الموظفين في قسم الموارد البشرية.', 'Observed a decrease in employee engagement in HR department.', 'إطلاق استبيان', 'Launch Survey', '2026-03-02'),
('low', '🟢', 'اكتمال تدريب الأمن السيبراني', 'Cybersecurity Training Completed', '80% من الموظفين أكملوا تدريب الأمن السيبراني.', '80% of employees have completed the cybersecurity training.', 'عرض التقرير', 'View Report', '2026-02-28'),
('high', '🟠', 'نقص في مخزون المعدات', 'Equipment Inventory Shortage', 'نقص حاد في أجهزة الكمبيوتر المحمولة للموظفين الجدد.', 'Severe shortage of laptops for new hires.', 'طلب معدات', 'Order Equipment', '2026-03-10'),
('critical', '🔴', 'ثغرة أمنية مكتشفة', 'Security Vulnerability Detected', 'تم اكتشاف ثغرة في خوادم الاختبار، يتطلب تدخل فوري.', 'Vulnerability detected in staging servers, immediate action required.', 'تطبيق تصحيح', 'Apply Patch', '2026-03-11');

-- 5. المشاريع الاستراتيجية والتنفيذية (Projects)
INSERT INTO projects (id, name, name_en, department_id, budget, spent, deadline, status, progress, risk) VALUES
('aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'تطبيق الجوال الشامل v3.0', 'Comprehensive Mobile App v3.0', '11111111-1111-1111-1111-111111111111', 450000, 310000, '2026-06-30', 'active', 68, 'high'),
('aaaa2222-aaaa-2222-aaaa-2222aaaa2222', 'تحديث البنية التحتية السحابية (AWS)', 'Cloud Infrastructure Upgrade', '11111111-1111-1111-1111-111111111111', 800000, 750000, '2026-04-15', 'active', 85, 'medium'),
('bbbb1111-bbbb-1111-bbbb-1111bbbb1111', 'حملة الوعي بالعلامة التجارية Q2', 'Q2 Brand Awareness Campaign', '22222222-2222-2222-2222-222222222222', 250000, 110000, '2026-05-30', 'active', 45, 'low'),
('bbbb2222-bbbb-2222-bbbb-2222bbbb2222', 'إطلاق موقع التجارة الإلكترونية', 'E-commerce Website Launch', '22222222-2222-2222-2222-222222222222', 300000, 295000, '2026-03-20', 'active', 94, 'low'),
('cccc1111-cccc-1111-cccc-1111cccc1111', 'نظام إدارة الأداء الداخلي', 'Internal Perf. Management System', '33333333-3333-3333-3333-333333333333', 150000, 145000, '2026-03-10', 'done', 100, 'low'),
('cccc2222-cccc-2222-cccc-2222cccc2222', 'برنامج استقطاب المواهب 2026', 'Talent Acquisition Program 2026', '33333333-3333-3333-3333-333333333333', 200000, 50000, '2026-12-31', 'active', 15, 'low'),
('dddd1111-dddd-1111-dddd-1111dddd1111', 'تدقيق مالي للربع الأول', 'Q1 Financial Audit', '44444444-4444-4444-4444-444444444444', 80000, 20000, '2026-04-10', 'active', 30, 'high'),
('eeee1111-eeee-1111-eeee-1111eeee1111', 'مشروع الذكاء الاصطناعي اللغوي', 'LLM AI Integration Project', '55555555-5555-5555-5555-555555555555', 600000, 150000, '2026-09-30', 'active', 25, 'medium'),
('ffff1111-ffff-1111-ffff-1111ffff1111', 'نظام الشكاوى التلقائي', 'Automated Ticketing System', '66666666-6666-6666-6666-666666666666', 120000, 90000, '2026-05-15', 'active', 72, 'low'),
('1111aaaa-1111-aaaa-1111-aaaa1111aaaa', 'ترقية نظام ERP', 'ERP System Upgrade', '11111111-1111-1111-1111-111111111111', 1200000, 400000, '2026-11-01', 'active', 35, 'medium'),
('2222bbbb-2222-bbbb-2222-bbbb2222bbbb', 'حملة التسويق الرقمي Q3', 'Q3 Digital Marketing Campaign', '22222222-2222-2222-2222-222222222222', 400000, 50000, '2026-08-30', 'active', 10, 'low'),
('3333cccc-3333-cccc-3333-cccc3333cccc', 'مبادرة رفاهية الموظفين', 'Employee Wellbeing Initiative', '33333333-3333-3333-3333-333333333333', 100000, 80000, '2026-04-30', 'active', 80, 'low'),
('4444dddd-4444-dddd-4444-dddd4444dddd', 'أتمتة التقارير المالية', 'Financial Reports Automation', '44444444-4444-4444-4444-444444444444', 250000, 200000, '2026-05-15', 'active', 85, 'medium'),
('5555eeee-5555-eeee-5555-eeee5555eeee', 'بحث تقنيات البلوك تشين', 'Blockchain Tech Research', '55555555-5555-5555-5555-555555555555', 300000, 100000, '2026-10-15', 'active', 20, 'high'),
('6666ffff-6666-ffff-6666-ffff6666ffff', 'تحسين مركز الاتصال', 'Call Center Optimization', '66666666-6666-6666-6666-666666666666', 150000, 140000, '2026-03-25', 'active', 95, 'low');

-- 6. مهام مفصلة للمشاريع (Tasks)
INSERT INTO tasks (title, title_en, project_id, estimated_hours, actual_hours, status, priority, due_date) VALUES
-- لـ مشروع تطبيق الجوال
('تصميم واجهة المستخدم لشاشة الدفع', 'Design UI for Payment Screen', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 20, 18, 'done', 'high', '2026-03-01'),
('تطوير واجهة برمجة تطبيقات (API) للمصادقة', 'Develop Auth API', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 40, 45, 'done', 'critical', '2026-03-05'),
('دمج بوابة الدفع الإلكتروني (Apple Pay)', 'Integrate Apple Pay Gateway', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 35, 20, 'in_progress', 'high', '2026-03-15'),
('اختبارات الأمان واختراق التطبيق', 'Security Penetration Testing', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 25, 0, 'pending', 'critical', '2026-04-01'),
('تحسين سرعة تحميل الشاشة الرئيسية', 'Optimize Home Screen Load Time', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 15, 8, 'in_progress', 'medium', '2026-03-20'),
('تصميم شاشات الإشعارات', 'Design Notification Screens', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 15, 15, 'done', 'medium', '2026-02-10'),
('برمجة الإشعارات الفورية (Push)', 'Develop Push Notifications', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 30, 10, 'in_progress', 'high', '2026-03-25'),
-- لـ البنية التحتية
('مراجعة خوادم AWS والنسخ الاحتياطي', 'Review AWS Servers & Backups', 'aaaa2222-aaaa-2222-aaaa-2222aaaa2222', 15, 12, 'review', 'high', '2026-03-12'),
('ترحيل قواعد البيانات للنسخة الجديدة', 'Migrate Databases to new version', 'aaaa2222-aaaa-2222-aaaa-2222aaaa2222', 50, 40, 'in_progress', 'critical', '2026-03-25'),
('إعداد حاويات Docker', 'Setup Docker Containers', 'aaaa2222-aaaa-2222-aaaa-2222aaaa2222', 40, 40, 'done', 'high', '2026-02-20'),
('تكوين مجموعات Kubernetes', 'Configure Kubernetes Clusters', 'aaaa2222-aaaa-2222-aaaa-2222aaaa2222', 60, 45, 'in_progress', 'critical', '2026-03-30'),
-- لـ التجارة الإلكترونية
('تحسين تحسين محركات البحث SEO', 'SEO Enhancements', 'bbbb2222-bbbb-2222-bbbb-2222bbbb2222', 30, 28, 'done', 'medium', '2026-03-08'),
('برمجة عربة التسوق وسلة المشتريات', 'Develop Shopping Cart Logic', 'bbbb2222-bbbb-2222-bbbb-2222bbbb2222', 45, 45, 'done', 'high', '2026-03-10'),
('إعداد خوادم استضافة الموقع', 'Setup Hosting Servers', 'bbbb2222-bbbb-2222-bbbb-2222bbbb2222', 12, 12, 'done', 'critical', '2026-02-28'),
('ربط بوابة شحن المنتجات', 'Integrate Shipping Gateway', 'bbbb2222-bbbb-2222-bbbb-2222bbbb2222', 25, 15, 'in_progress', 'high', '2026-03-18'),
('انشاء صفحات المنتجات الديناميكية', 'Create Dynamic Product Pages', 'bbbb2222-bbbb-2222-bbbb-2222bbbb2222', 40, 0, 'pending', 'medium', '2026-03-25'),
-- Projects New
('تحليل متطلبات النظام الجديد', 'Analyze New System Requirements', '1111aaaa-1111-aaaa-1111-aaaa1111aaaa', 80, 80, 'done', 'high', '2026-01-15'),
('اختيار المورد المناسب', 'Select Suitable Vendor', '1111aaaa-1111-aaaa-1111-aaaa1111aaaa', 40, 45, 'done', 'critical', '2026-02-10'),
('تحديد الميزانية والقنوات', 'Define Budget & Channels', '2222bbbb-2222-bbbb-2222-bbbb2222bbbb', 20, 15, 'in_progress', 'medium', '2026-03-20'),
('تطوير المحتوى الإبداعي', 'Develop Creative Content', '2222bbbb-2222-bbbb-2222-bbbb2222bbbb', 80, 0, 'pending', 'high', '2026-05-15'),
('تصميم استبيان الرفاهية', 'Design Wellbeing Survey', '3333cccc-3333-cccc-3333-cccc3333cccc', 10, 10, 'done', 'medium', '2026-01-20'),
('مراجعة التقارير الحالية', 'Review Existing Reports', '4444dddd-4444-dddd-4444-dddd4444dddd', 15, 15, 'done', 'low', '2025-12-10'),
('كتابة سكريبتات الأتمتة', 'Write Automation Scripts', '4444dddd-4444-dddd-4444-dddd4444dddd', 100, 90, 'in_progress', 'high', '2026-03-30');

-- 7. ملاحظة مهمة جداً بخصوص المستخدمين و IDP والـ Badges
-- لا تقم بإدراج قيم لجدول `profiles` مباشرة هنا بدون إنشاء المصادقة في Auth Services
-- ولكن إذا كنت تختبر البيانات محلياً فقط ولا تستخدم Supabase Auth الحي يمكنك التجربة.
-- الجدول مُعد ليربط مع auth.users
