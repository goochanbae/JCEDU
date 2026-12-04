-- 010: '대표' 권한(ceo). 데이터는 보기만 하고 댓글은 달 수 있음 (업무 수정·등록·일일보고 작성 불가)
alter table public.members drop constraint if exists members_role_check;
alter table public.members add constraint members_role_check check (role = any (array['admin','member','viewer','ceo']));
drop policy if exists cmt_insert on public.item_comments;
create policy cmt_insert on public.item_comments for insert to authenticated
  with check (public.member_role() = any (array['admin','member','ceo']) and author = public.my_name());
