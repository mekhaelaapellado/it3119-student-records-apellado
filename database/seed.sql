
-- Step 9: Insert linked synthetic demonstration records

-- 1. Add demonstration department if it does not exist
insert into public.department (department_name)
select 'Demo Computing Department'
where not exists (
  select 1
  from public.department
  where department_name = 'Demo Computing Department'
);

-- 2. Add demonstration course if it does not exist
insert into public.courses
  (course_code, course_name, department_id)
select
  'DEMO-BSIT',
  'Demo Information Technology',
  d.department_id
from public.department d
where d.department_name = 'Demo Computing Department'
and not exists (
  select 1
  from public.courses c
  where c.course_code = 'DEMO-BSIT'
);

-- 3. Add demonstration student if it does not exist
insert into public.students
  (student_no, first_name, last_name, course, year_level, email, course_id)
select
  'DEMO-001',
  'Ana',
  'Sample',
  'Demo Information Technology',
  3,
  'ana.sample@example.com',
  c.course_id
from public.courses c
where c.course_code = 'DEMO-BSIT'
on conflict (student_no) do nothing;

-- 4. Verify the demonstration record
select
  s.student_no,
  s.first_name,
  c.course_code,
  d.department_name
from public.students s
left join public.courses c on c.course_id = s.course_id
left join public.department d on d.department_id = c.department_id
where s.student_no = 'DEMO-001';
