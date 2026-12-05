
-- Step 11: Student Records System Queries

-- 1. Display all student records
select *
from public.students
order by id;

-- 2. Search for a student by student number
select *
from public.students
where student_no = 'DEMO-001';

-- 3. Display students by course
select
  s.student_no,
  s.first_name,
  s.last_name,
  s.course,
  s.year_level
from public.students s
where s.course_id = 1;

-- 4. Count students enrolled in each course
select
  c.course_code,
  c.course_name,
  count(s.id) as total_students
from public.courses c
left join public.students s on s.course_id = c.course_id
group by c.course_id, c.course_code, c.course_name
order by c.course_code;

-- 5. Display students with their course and department
select
  s.student_no,
  s.first_name,
  s.last_name,
  c.course_code,
  c.course_name,
  d.department_name
from public.students s
left join public.courses c on c.course_id = s.course_id
left join public.department d on d.department_id = c.department_id
order by s.last_name, s.first_name;
