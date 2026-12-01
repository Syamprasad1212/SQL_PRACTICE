create table students(
student_id SERIAL Primary key,
name varchar(100),
age int
);

select * from students;

insert into students(name,age) 
values ('syam',19),
		('ram',18),
		('subbu',20);
/*Alter*/
alter table students add email text Default 'not provided';
alter table students drop email;
alter table students rename email to full_email;
alter table students alter column age type smallint;
alter table students alter column age set Default 18;
alter table students alter column age drop Default ;
alter table students add constraint age_check check(age>=0);
alter table students drop constraint age_check ;
alter table students rename to school_students;
select * from school_students;


