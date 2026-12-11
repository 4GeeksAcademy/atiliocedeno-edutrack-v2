/* 1 */

select students.name, courses.title, enrollments.completion_percentage
from enrollments
inner join students on enrollments.student_id = students.id
inner join courses on enrollments.course_id = courses.id;


/* 2 */

select students.name, students.email, courses.title
from enrollments
inner join students on enrollments.student_id = students.id
inner join courses on enrollments.course_id = courses.id
where enrollments.passed = true;

/* 3 */

select
    courses.instructor_name,
    avg(enrollments.completion_percentage) as promedio
from enrollments
inner join courses on enrollments.course_id = courses.id
group by courses.instructor_name
order by promedio desc;

/* 4 */
select students.name
from students
left join enrollments on enrollments.student_id = students.id
where enrollments.id is null;

/* 5 */
select courses.title
from courses
left join enrollments on enrollments.course_id = courses.id
where enrollments.id is null;

/* 6 */
select
    students.name,
    count(distinct enrollments.course_id) as cantidad_cursos
from students
inner join enrollments on enrollments.student_id = students.id
group by students.id, students.name
having count(distinct enrollments.course_id) > 1
order by cantidad_cursos desc, students.name;

/* 7 */
select
    courses.category,
    round(sum(courses.monthly_fee), 2) as ingresos_totales
from courses
inner join enrollments on enrollments.course_id = courses.id
group by courses.category
order by ingresos_totales desc;

/* 8 */
select
    courses.instructor_name,
    count(distinct enrollments.student_id) as cantidad_estudiantes
from courses
left join enrollments on enrollments.course_id = courses.id
group by courses.instructor_name
order by cantidad_estudiantes desc, courses.instructor_name;

/* 9 */
select
    enrollments.id as enrollment_id,
    enrollments.student_id
from enrollments
left join students on students.id = enrollments.student_id
where students.id is null;

/* 10 */
select
    enrollments.id as enrollment_id,
    enrollments.course_id
from enrollments
left join courses on courses.id = enrollments.course_id
where courses.id is null;
