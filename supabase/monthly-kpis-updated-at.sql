-- The existing monthly_kpis update trigger requires this timestamp column.
-- Without it, saving revised KPI averages fails and retains the older values.
alter table public.monthly_kpis
  add column if not exists updated_at timestamptz not null default now();
