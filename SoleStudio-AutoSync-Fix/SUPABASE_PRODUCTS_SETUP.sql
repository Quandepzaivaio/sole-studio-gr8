-- SOLE STUDIO: Supabase product sync (DEMO)
-- Chay trong Supabase Dashboard > SQL Editor.
-- Canh bao: chinh sach ghi cong khai chi phu hop do an/demo, khong an toan cho kinh doanh that.

create table if not exists public.products (
  id text primary key,
  payload jsonb not null,
  name text,
  price numeric default 0,
  old_price numeric default 0,
  category text,
  description text,
  stock integer default 0,
  image text
);

alter table public.products add column if not exists payload jsonb;
alter table public.products enable row level security;

drop policy if exists "Sole products public read" on public.products;
create policy "Sole products public read"
on public.products for select to anon, authenticated using (true);

drop policy if exists "Sole products demo insert" on public.products;
create policy "Sole products demo insert"
on public.products for insert to anon, authenticated with check (true);

drop policy if exists "Sole products demo update" on public.products;
create policy "Sole products demo update"
on public.products for update to anon, authenticated using (true) with check (true);

drop policy if exists "Sole products demo delete" on public.products;
create policy "Sole products demo delete"
on public.products for delete to anon, authenticated using (true);
