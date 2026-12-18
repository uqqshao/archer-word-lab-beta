-- Run only in a NEW Supabase test project.
create table if not exists public.wordlab_beta_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  revision bigint not null check(revision > 0),
  state jsonb not null check(jsonb_typeof(state) = 'object'),
  updated_at timestamptz not null default now()
);
alter table public.wordlab_beta_progress enable row level security;
revoke all on public.wordlab_beta_progress from anon, authenticated;
grant select, insert, update on public.wordlab_beta_progress to authenticated;
drop policy if exists beta_read_own on public.wordlab_beta_progress;
create policy beta_read_own on public.wordlab_beta_progress for select to authenticated using ((select auth.uid())=user_id);
drop policy if exists beta_insert_own on public.wordlab_beta_progress;
create policy beta_insert_own on public.wordlab_beta_progress for insert to authenticated with check ((select auth.uid())=user_id);
drop policy if exists beta_update_own on public.wordlab_beta_progress;
create policy beta_update_own on public.wordlab_beta_progress for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
-- Optimistic concurrency: a stale revision cannot overwrite a newer one.
create or replace function public.wordlab_beta_save(p_expected bigint,p_state jsonb)
returns bigint language plpgsql security invoker set search_path = '' as $$
declare uid uuid := auth.uid(); result bigint;
begin
  if uid is null or p_expected is null or p_expected < 0 or p_state is null or jsonb_typeof(p_state) <> 'object' then
    raise exception 'Invalid request';
  end if;
  if p_expected = 0 then
    insert into public.wordlab_beta_progress(user_id,revision,state)
    values (uid,1,p_state) on conflict(user_id) do nothing returning revision into result;
  else
    update public.wordlab_beta_progress set revision=revision+1,state=p_state,updated_at=now()
    where user_id=uid and revision=p_expected returning revision into result;
  end if;
  return result;
end; $$;
revoke all on function public.wordlab_beta_save(bigint,jsonb) from public, anon;
grant execute on function public.wordlab_beta_save(bigint,jsonb) to authenticated;
