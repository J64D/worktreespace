CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE SCHEMA IF NOT EXISTS worktree;

CREATE TABLE IF NOT EXISTS worktree.projects (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'Em andamento'
    CHECK (status IN ('Em andamento', 'Em risco', 'Concluído', 'Pausado')),
  progress SMALLINT NOT NULL DEFAULT 0 CHECK (progress BETWEEN 0 AND 100),
  start_date DATE,
  due_date DATE,
  owner_id TEXT,
  health_score SMALLINT CHECK (health_score BETWEEN 0 AND 100),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  archived_at TIMESTAMPTZ
);
CREATE INDEX IF NOT EXISTS projects_status_due_idx
  ON worktree.projects (status, due_date) WHERE archived_at IS NULL;
CREATE INDEX IF NOT EXISTS projects_updated_idx ON worktree.projects (updated_at DESC);

CREATE TABLE IF NOT EXISTS worktree.tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id UUID NOT NULL REFERENCES worktree.projects(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'Pendente'
    CHECK (status IN ('Pendente', 'Em andamento', 'Bloqueada', 'Concluída')),
  priority TEXT NOT NULL DEFAULT 'Média'
    CHECK (priority IN ('Baixa', 'Média', 'Alta', 'Crítica')),
  assignee_id TEXT,
  due_date DATE,
  completed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS tasks_project_status_idx ON worktree.tasks (project_id, status);
CREATE INDEX IF NOT EXISTS tasks_due_idx ON worktree.tasks (due_date) WHERE status <> 'Concluída';

CREATE TABLE IF NOT EXISTS worktree.audit_findings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id UUID REFERENCES worktree.projects(id) ON DELETE SET NULL,
  rule_key TEXT NOT NULL,
  severity TEXT NOT NULL CHECK (severity IN ('Baixo', 'Médio', 'Alto', 'Crítico')),
  probability NUMERIC(5,2) CHECK (probability BETWEEN 0 AND 100),
  title TEXT NOT NULL,
  details TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'Aberto' CHECK (status IN ('Aberto', 'Em análise', 'Resolvido', 'Ignorado')),
  detected_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  resolved_at TIMESTAMPTZ,
  evidence JSONB NOT NULL DEFAULT '{}'::jsonb
);
CREATE INDEX IF NOT EXISTS audit_findings_open_idx ON worktree.audit_findings (detected_at DESC) WHERE status = 'Aberto';
