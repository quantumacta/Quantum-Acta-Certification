-- Quantum Acta Certification — proposed schema foundation v0.2.0
-- Review before applying. RLS is enabled; policies are intentionally NOT opened here.
-- Add reviewed role policies and server-side RPC/functions before production use.

create extension if not exists pgcrypto;

create table if not exists public.learner_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  preferred_language text not null default 'en' check (preferred_language in ('en','ar')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.learning_paths (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  title_en text not null,
  title_ar text not null,
  description_en text,
  description_ar text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.competencies (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  title_en text not null,
  title_ar text not null,
  description_en text,
  description_ar text,
  created_at timestamptz not null default now()
);

create table if not exists public.path_competencies (
  learning_path_id uuid not null references public.learning_paths(id) on delete cascade,
  competency_id uuid not null references public.competencies(id) on delete restrict,
  required boolean not null default true,
  primary key (learning_path_id, competency_id)
);

create table if not exists public.learning_activities (
  id uuid primary key default gen_random_uuid(),
  learning_path_id uuid references public.learning_paths(id) on delete set null,
  title text not null,
  activity_type text not null check (activity_type in ('theoretical','practical','assessment','project')),
  description text,
  created_at timestamptz not null default now()
);

create table if not exists public.learner_evidence (
  id uuid primary key default gen_random_uuid(),
  learner_id uuid not null references public.learner_profiles(id) on delete cascade,
  activity_id uuid references public.learning_activities(id) on delete set null,
  competency_id uuid not null references public.competencies(id) on delete restrict,
  evidence_type text not null check (evidence_type in ('url','description','file_reference','assessment_result')),
  evidence_description text not null,
  evidence_uri text,
  submitted_at timestamptz not null default now()
);

create table if not exists public.certificate_requests (
  id uuid primary key default gen_random_uuid(),
  learner_id uuid not null references public.learner_profiles(id) on delete restrict,
  learning_path_id uuid not null references public.learning_paths(id) on delete restrict,
  status text not null default 'pending' check (status in ('pending','approved','rejected','withdrawn')),
  learner_note text,
  submitted_at timestamptz not null default now(),
  decided_at timestamptz
);

create table if not exists public.request_evidence (
  request_id uuid not null references public.certificate_requests(id) on delete cascade,
  evidence_id uuid not null references public.learner_evidence(id) on delete restrict,
  primary key (request_id, evidence_id)
);

create table if not exists public.review_decisions (
  id uuid primary key default gen_random_uuid(),
  request_id uuid not null references public.certificate_requests(id) on delete restrict,
  reviewer_id uuid not null references auth.users(id) on delete restrict,
  decision text not null check (decision in ('approved','rejected','needs_revision')),
  rationale text not null,
  decided_at timestamptz not null default now()
);

create table if not exists public.issued_certificates (
  id uuid primary key default gen_random_uuid(),
  request_id uuid not null unique references public.certificate_requests(id) on delete restrict,
  learner_id uuid not null references public.learner_profiles(id) on delete restrict,
  certificate_number text not null unique,
  verification_token_hash text not null unique,
  title_en text not null,
  title_ar text not null,
  issued_at timestamptz not null default now(),
  status text not null default 'active' check (status in ('active','revoked'))
);

create index if not exists idx_evidence_learner on public.learner_evidence(learner_id);
create index if not exists idx_requests_learner on public.certificate_requests(learner_id);
create index if not exists idx_requests_status on public.certificate_requests(status);
create index if not exists idx_reviews_request on public.review_decisions(request_id);

-- Lock down all tables by default. Add narrowly scoped policies after role design.
alter table public.learner_profiles enable row level security;
alter table public.learning_paths enable row level security;
alter table public.competencies enable row level security;
alter table public.path_competencies enable row level security;
alter table public.learning_activities enable row level security;
alter table public.learner_evidence enable row level security;
alter table public.certificate_requests enable row level security;
alter table public.request_evidence enable row level security;
alter table public.review_decisions enable row level security;
alter table public.issued_certificates enable row level security;

comment on schema public is 'Quantum Acta Certification foundation; production access policies and server-side workflows remain to be implemented.';
