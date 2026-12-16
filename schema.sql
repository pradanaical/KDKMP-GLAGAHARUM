-- Jalankan seluruh SQL ini di Supabase SQL Editor.
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  sku text unique,
  category text not null default 'Sembako',
  unit text not null default 'pcs',
  stock numeric not null default 0 check (stock >= 0),
  min_stock numeric not null default 0 check (min_stock >= 0),
  purchase_price numeric not null default 0,
  selling_price numeric not null default 0,
  created_at timestamptz not null default now()
);
create table if not exists public.stock_movements (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id),
  movement_type text not null check (movement_type in ('in','out')),
  quantity numeric not null check (quantity > 0),
  note text,
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now()
);
alter table public.products enable row level security;
alter table public.stock_movements enable row level security;
-- Kebijakan awal: hanya pengguna yang sudah login dapat membaca dan mengelola data.
create policy "authenticated users manage products" on public.products
for all to authenticated using (true) with check (true);
create policy "authenticated users manage stock movements" on public.stock_movements
for all to authenticated using (true) with check (true);

create or replace function public.record_stock_movement(
  p_product_id uuid, p_type text, p_quantity numeric, p_note text default ''
) returns void language plpgsql security invoker as $$
declare current_stock numeric;
begin
  if p_type not in ('in','out') or p_quantity <= 0 then
    raise exception 'Jenis atau jumlah mutasi tidak valid';
  end if;
  select stock into current_stock from public.products where id=p_product_id for update;
  if not found then raise exception 'Barang tidak ditemukan'; end if;
  if p_type='out' and current_stock < p_quantity then
    raise exception 'Stok tidak mencukupi';
  end if;
  update public.products set stock = stock + case when p_type='in' then p_quantity else -p_quantity end
    where id=p_product_id;
  insert into public.stock_movements(product_id,movement_type,quantity,note,created_by)
    values(p_product_id,p_type,p_quantity,p_note,auth.uid());
end; $$;
grant execute on function public.record_stock_movement(uuid,text,numeric,text) to authenticated;
