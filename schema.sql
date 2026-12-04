-- JPS SCHOOL FINANCE - schéma initial Supabase (PostgreSQL)
-- À faire valider et compléter avant toute utilisation en production.
create extension if not exists pgcrypto;

create table if not exists public.schools (
 id uuid primary key default gen_random_uuid(),
 name text not null, school_type text not null check (school_type in ('Maternelle','Primaire','Secondaire','Complexe scolaire')),
 address text, created_at timestamptz not null default now()
);
create table if not exists public.school_years (
 id uuid primary key default gen_random_uuid(), school_id uuid not null references public.schools(id) on delete cascade,
 label text not null, is_active boolean not null default false, unique(school_id,label)
);
create table if not exists public.school_classes (
 id uuid primary key default gen_random_uuid(), school_id uuid not null references public.schools(id) on delete cascade,
 name text not null, section text, level text not null
);
create table if not exists public.students (
 id uuid primary key default gen_random_uuid(), school_id uuid not null references public.schools(id) on delete cascade,
 class_id uuid references public.school_classes(id), matricule text not null, full_name text not null,
 parent_phone text, address text, birth_date date, created_at timestamptz not null default now(),
 unique(school_id,matricule)
);
create table if not exists public.fee_items (
 id uuid primary key default gen_random_uuid(), school_id uuid not null references public.schools(id) on delete cascade,
 class_id uuid references public.school_classes(id), label text not null, amount numeric(14,2) not null check(amount>=0),
 currency char(3) not null check(currency in ('CDF','USD')), due_date date
);
create table if not exists public.payments (
 id uuid primary key default gen_random_uuid(), school_id uuid not null references public.schools(id) on delete cascade,
 student_id uuid not null references public.students(id), receipt_no text not null, paid_at timestamptz not null default now(),
 amount numeric(14,2) not null check(amount>0), currency char(3) not null check(currency in ('CDF','USD')),
 payment_method text not null, description text, recorded_by uuid, created_at timestamptz not null default now(),
 unique(school_id,receipt_no)
);
create table if not exists public.expenses (
 id uuid primary key default gen_random_uuid(), school_id uuid not null references public.schools(id) on delete cascade,
 expense_date date not null, category text not null, description text not null,
 amount numeric(14,2) not null check(amount>0), currency char(3) not null check(currency in ('CDF','USD')),
 recorded_by uuid, created_at timestamptz not null default now()
);
create table if not exists public.audit_logs (
 id uuid primary key default gen_random_uuid(), school_id uuid references public.schools(id),
 actor_id uuid, action text not null, entity_type text, entity_id uuid,
 old_values jsonb, new_values jsonb, reason text, created_at timestamptz not null default now()
);
-- Sécurité : activer RLS et créer des politiques strictes avant d'exposer les tables.
alter table public.schools enable row level security;
alter table public.school_years enable row level security;
alter table public.school_classes enable row level security;
alter table public.students enable row level security;
alter table public.fee_items enable row level security;
alter table public.payments enable row level security;
alter table public.expenses enable row level security;
alter table public.audit_logs enable row level security;
-- Aucune politique permissive n'est créée ici volontairement.
