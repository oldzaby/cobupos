create table if not exists public.pos_sales_archive (
  owner_id uuid not null references auth.users(id) on delete cascade,
  sale_id text not null,
  business_day date not null,
  sold_at bigint not null,
  table_id text not null,
  table_label text not null,
  payload jsonb not null,
  archived_at timestamptz not null default now(),
  primary key (owner_id, sale_id)
);

create index if not exists pos_sales_archive_owner_day_table_time_idx
  on public.pos_sales_archive (owner_id, business_day, table_id, sold_at desc);

alter table public.pos_sales_archive enable row level security;

drop policy if exists "Owners read their sales archive" on public.pos_sales_archive;
create policy "Owners read their sales archive"
  on public.pos_sales_archive for select
  to authenticated
  using (owner_id = auth.uid());

drop policy if exists "Owners insert their sales archive" on public.pos_sales_archive;
create policy "Owners insert their sales archive"
  on public.pos_sales_archive for insert
  to authenticated
  with check (owner_id = auth.uid());

drop policy if exists "Owners update their sales archive" on public.pos_sales_archive;
create policy "Owners update their sales archive"
  on public.pos_sales_archive for update
  to authenticated
  using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

grant select, insert, update on public.pos_sales_archive to authenticated;
