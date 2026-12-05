
-- Step 11: Create a view for student records

create or replace view public.student_records_view as
select
  s.id,
  s.student_no,
  s.first_name,
  s.last_name,
  s.course,
  s.year_level,
  s.email,
  c.course_code,
  c.course_name,
  d.department_name
from public.students s
left join public.courses c
  on s.course_id = c.course_id
left join public.department d
  on c.department_id = d.department_id;
