-- Students who created an account, newest first.
-- Run in Supabase → SQL Editor. Only the project owner can see this; the
-- website itself never reads it. Name and district are what each student typed
-- or picked on the Create account form.
select
  u.raw_user_meta_data->>'full_name'                as name,
  u.raw_user_meta_data->>'district'                 as district,
  u.email,
  u.created_at::date                                as joined,
  (u.email_confirmed_at is not null)                as email_confirmed,
  u.last_sign_in_at                                 as last_sign_in,
  coalesce(jsonb_array_length(p.state->'tests'),0)  as tests_taken,
  p.updated_at                                      as last_progress_saved
from auth.users u
left join public.pcsm_progress p on p.user_id = u.id
order by u.created_at desc;

-- Students per district:
--   select coalesce(raw_user_meta_data->>'district','(not given)') as district, count(*)
--   from auth.users group by 1 order by 2 desc;
