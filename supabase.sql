-- Trạm dừng: chạy toàn bộ file này một lần trong Supabase → SQL Editor → New query → Run.

-- 1) Bảng lưu mọi thứ: nhật ký, việc, ghi chú, thư mục, ảnh tuần...
create table if not exists public.items (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  k          text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, k)
);

-- 2) Chỉ chủ tài khoản mới đọc / ghi được dữ liệu của mình
alter table public.items enable row level security;

drop policy if exists "own rows" on public.items;
create policy "own rows" on public.items
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

-- 3) Kho chứa ảnh và tệp (riêng tư)
insert into storage.buckets (id, name, public, file_size_limit)
values ('files', 'files', false, 52428800)
on conflict (id) do nothing;

-- 4) Mỗi người chỉ đụng được tới thư mục mang tên id của mình
drop policy if exists "own files read"   on storage.objects;
drop policy if exists "own files write"  on storage.objects;
drop policy if exists "own files update" on storage.objects;
drop policy if exists "own files delete" on storage.objects;

create policy "own files read" on storage.objects for select to authenticated
  using (bucket_id = 'files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own files write" on storage.objects for insert to authenticated
  with check (bucket_id = 'files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own files update" on storage.objects for update to authenticated
  using (bucket_id = 'files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own files delete" on storage.objects for delete to authenticated
  using (bucket_id = 'files' and (storage.foldername(name))[1] = auth.uid()::text);
