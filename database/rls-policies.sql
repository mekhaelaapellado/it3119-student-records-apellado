
-- Replace BOTH quoted UUID values with your two Auth user IDs.
do $$
declare
  allowed_ids text := $ids$
    'dbb7a94a-eaf7-4986-be8e-24cdd1c54ddc'::uuid,
    '1d90522e-e598-43fe-8ca8-783e161f6155'::uuid
  $ids$;
  t text;
begin
  foreach t in array array['department', 'courses', 'students'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('revoke all on table public.%I from anon, authenticated', t);
    execute format('grant select on table public.%I to authenticated', t);
    execute format('drop policy if exists class_operator_access on public.%I', t);
    execute format(
      'create policy class_operator_access on public.%I
       for all to authenticated
       using ((select auth.uid()) in (%s))
       with check ((select auth.uid()) in (%s))',
      t, allowed_ids, allowed_ids
    );
  end loop;
end;
$$;

-- Restore Student Records Add, Edit, and Delete permissions.
grant usage on schema public to authenticated;
grant insert, update, delete on public.students to authenticated;
grant usage, select on sequence public.students_id_seq to authenticated;
