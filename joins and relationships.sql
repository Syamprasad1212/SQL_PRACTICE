create table students(
student_id SERIAL Primary key,
name varchar(100) not null
);

insert into students (name)
values
('Akarsh Vyas'), ('Simran Mehta'), ('Rohan Gupta');

select * from students;

CREATE TABLE student_profiles (
  student_id INT PRIMARY KEY,
  address TEXT,
  age INT,
  phone VARCHAR(15)
);

INSERT INTO student_profiles (student_id, address, age, phone)
VALUES
(1, 'Delhi, India', 22, '9999999999'),
(2, 'Mumbai, India', 21, '8888888888'),
(3, 'Bangalore, India', 23, '7777777777');


select * from student_profiles;

ALTER TABLE student_profiles
ADD CONSTRAINT fk_student_id
FOREIGN KEY (student_id)
REFERENCES students(student_id);

SELECT s.student_id, s.name, sp.address, sp.age, sp.phone
FROM students s
JOIN student_profiles sp ON s.student_id = sp.student_id;


/*One to many*/

CREATE TABLE students1 (
  student_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE marks (
  mark_id SERIAL PRIMARY KEY,
  student_id INT,
  subject VARCHAR(50),
  marks INT,
  FOREIGN KEY (student_id) REFERENCES students1(student_id)
);

INSERT INTO students1 (name)
VALUES ('Akarsh Vyas'), ('Simran Mehta'), ('Rohan Gupta');



INSERT INTO marks (student_id, subject, marks)
VALUES
(1, 'English', 85), (1, 'Math', 89), (1, 'Science', 92),
(2, 'English', 80), (2, 'Math', 75), (2, 'Science', 78),
(3, 'English', 72), (3, 'Math', 70), (3, 'Science', 74);



select * from students1;
select * from marks;

select * from students1 join marks on students1.student_id =marks.student_id;

select s.name,m.subject,m.marks from students1 s join marks m on s.student_id =m.student_id;

select s.name,m.subject,m.marks from students1 s join marks m on s.student_id =m.student_id
where name='Simran Mehta';

INSERT INTO students1 (name)
VALUES ('Syam Prasad');

select s.name,m.subject,m.marks from students1 s left join marks m on s.student_id =m.student_id;

select s.name,m.subject,m.marks from students1 s cross join marks m;


