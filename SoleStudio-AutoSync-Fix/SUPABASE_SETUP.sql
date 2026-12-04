-- Chạy phần này trong SQL Editor của Supabase sau khi đã tạo bảng products
alter table public.products add column if not exists payload jsonb;

-- Demo: cho phép đọc/ghi dữ liệu sản phẩm qua website.
-- LƯU Ý: các policy này cho phép người truy cập công khai ghi/xóa sản phẩm.
-- Chỉ dùng cho bản demo; website bán hàng thật cần xác thực quản trị phía máy chủ.
drop policy if exists "Public can insert products" on public.products;
drop policy if exists "Public can update products" on public.products;
drop policy if exists "Public can delete products" on public.products;
create policy "Public can insert products" on public.products for insert to anon, authenticated with check (true);
create policy "Public can update products" on public.products for update to anon, authenticated using (true) with check (true);
create policy "Public can delete products" on public.products for delete to anon, authenticated using (true);

-- Demo: cho phép website kiểm tra trạng thái giao dịch khớp mã đơn.
-- Chỉ dùng demo; dữ liệu giao dịch có thể được đọc công khai qua API.
drop policy if exists "Public can read sepay transactions" on public.sepay_transactions;
create policy "Public can read sepay transactions"
on public.sepay_transactions for select to anon, authenticated
using (true);
