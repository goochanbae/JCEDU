-- 009: 앱 설정 저장소 (대표님용 '업무 분장' 페이지 구성: 업무 덩어리·메인 담당·연결 카테고리)
create table if not exists public.app_settings (
  key text primary key,
  value jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  updated_by text
);
alter table public.app_settings enable row level security;
drop policy if exists app_settings_read on public.app_settings;
drop policy if exists app_settings_admin on public.app_settings;
create policy app_settings_read  on public.app_settings for select to authenticated using (public.member_role() is not null);
create policy app_settings_admin on public.app_settings for all    to authenticated using (public.member_role() = 'admin') with check (public.member_role() = 'admin');
do $$ begin
  if not exists (select 1 from pg_publication_tables where pubname='supabase_realtime' and tablename='app_settings') then
    alter publication supabase_realtime add table public.app_settings;
  end if;
end $$;
