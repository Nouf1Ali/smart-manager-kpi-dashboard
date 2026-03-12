-- Smart Manager Dashboard - Supabase Database Schema
-- ---------------------------------------------------------
-- هذا الملف يحتوي على هيكل قواع البيانات (Tables & Enums) الكامل للمشروع
-- يمكن تنفيذه في Supabase SQL Editor

-- 1. أنواع البيانات الثابتة (Enums)
CREATE TYPE user_role AS ENUM ('employee', 'dept_manager', 'ceo');
CREATE TYPE project_status AS ENUM ('planning', 'active', 'on_hold', 'done', 'cancelled');
CREATE TYPE task_status AS ENUM ('pending', 'in_progress', 'review', 'done');
CREATE TYPE priority_level AS ENUM ('low', 'medium', 'high', 'critical');
CREATE TYPE risk_level AS ENUM ('low', 'medium', 'high');
CREATE TYPE alert_severity AS ENUM ('low', 'medium', 'high', 'critical');

-- 2. إعدادات الشركة (Company Settings)
CREATE TABLE company_settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_name TEXT NOT NULL DEFAULT 'شركتي',
  company_name_en TEXT DEFAULT 'My Company',
  primary_color TEXT DEFAULT '#1E3A5F',
  secondary_color TEXT DEFAULT '#2E86AB',
  accent_color TEXT DEFAULT '#28A745',
  default_language TEXT DEFAULT 'ar', 
  currency TEXT DEFAULT 'SAR',
  enable_ai_assistant BOOLEAN DEFAULT true,
  enable_gamification BOOLEAN DEFAULT true,
  ai_model TEXT DEFAULT 'gemini-1.5-flash',
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. الأقسام (Departments)
CREATE TABLE departments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL, 
  name_en TEXT,
  budget DECIMAL(12,2) DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. المستخدمين والملفات الشخصية (Profiles)
CREATE TABLE profiles (
  id UUID REFERENCES auth.users PRIMARY KEY, -- يُربط بمصادقة Supabase Auth
  full_name TEXT NOT NULL, 
  email TEXT UNIQUE NOT NULL,
  phone TEXT,
  avatar_url TEXT, 
  role user_role DEFAULT 'employee',
  is_admin BOOLEAN DEFAULT false,
  department_id UUID REFERENCES departments(id) ON DELETE SET NULL,
  manager_id UUID REFERENCES profiles(id) ON DELETE SET NULL, -- المدير المباشر
  is_active BOOLEAN DEFAULT true,
  joined_date DATE DEFAULT CURRENT_DATE,
  total_points INTEGER DEFAULT 0, -- نقاط نظام التحفيز
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- تحديث جدول الأقسام لإضافة مدير القسم (بعد إنشاء الحسابات)
ALTER TABLE departments ADD COLUMN manager_id UUID REFERENCES profiles(id) ON DELETE SET NULL;

-- 5. المشاريع (Projects)
CREATE TABLE projects (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL, 
  name_en TEXT,
  department_id UUID REFERENCES departments(id) ON DELETE CASCADE,
  manager_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
  budget DECIMAL(12,2) DEFAULT 0,
  spent DECIMAL(12,2) DEFAULT 0,
  deadline DATE, 
  status project_status DEFAULT 'planning',
  progress INTEGER DEFAULT 0,
  risk risk_level DEFAULT 'low',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6. المهام (Tasks)
CREATE TABLE tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
  assignee_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
  title TEXT NOT NULL, 
  title_en TEXT,
  estimated_hours DECIMAL(6,2) DEFAULT 0,
  actual_hours DECIMAL(6,2) DEFAULT 0, 
  status task_status DEFAULT 'pending', 
  priority priority_level DEFAULT 'medium',
  due_date DATE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. خطط التطوير الفردية (Development Plans - IDP)
CREATE TABLE development_plans (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  employee_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  mentor_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
  skill_target TEXT NOT NULL, 
  skill_target_en TEXT,
  deadline DATE,
  progress INTEGER DEFAULT 0, 
  status TEXT DEFAULT 'active',
  resources JSONB DEFAULT '[]', -- مصادر التعلم (روابط، كورسات) كنوع JSON
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 8. شارات الإنجاز (Badges - Gamification)
CREATE TABLE badges (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  employee_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  badge_type TEXT NOT NULL, -- نوع الشارة (مثلاً 'star', 'early_finisher')
  note TEXT,
  earned_at TIMESTAMPTZ DEFAULT NOW()
);

-- 9. سجل الساعات الأسبوعية (Timesheets)
CREATE TABLE timesheets (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  employee_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  logged_date DATE NOT NULL,
  hours_worked DECIMAL(4,2) DEFAULT 0,
  tasks_completed INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 10. سجلات مؤشرات الأداء (KPI Records History)
CREATE TABLE kpi_records (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  target_type TEXT NOT NULL, -- 'company', 'department', 'employee'
  target_id UUID, -- يمكن أن يكون فارغاً إذا كان المؤشر على مستوى الشركة
  metric_name TEXT NOT NULL, -- اسم المؤشر مثل 'completion_rate' أو 'spending'
  metric_value DECIMAL(12,2) NOT NULL,
  recorded_date DATE NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 11. التنبيهات وإشعارات الذكاء الاصطناعي (AI Alerts)
CREATE TABLE alerts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  severity alert_severity DEFAULT 'medium',
  icon TEXT,
  title_ar TEXT NOT NULL,
  title_en TEXT,
  msg_ar TEXT,
  msg_en TEXT,
  action_ar TEXT,
  action_en TEXT,
  is_resolved BOOLEAN DEFAULT false,
  alert_date DATE DEFAULT CURRENT_DATE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- بيانات أولية
INSERT INTO company_settings (company_name, company_name_en) VALUES ('شركة المستقبل', 'Future Company');
