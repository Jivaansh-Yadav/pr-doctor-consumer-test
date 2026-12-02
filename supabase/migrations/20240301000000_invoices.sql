create table invoices (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid not null,
  total_cents integer not null,
  created_at timestamptz not null default now()
);

alter table invoices enable row level security;
