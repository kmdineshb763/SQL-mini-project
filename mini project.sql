create database library

use library

create table students(
student_id int primary key auto_increment,
name varchar(100) not null,
email varchar(100) unique not null,
department varchar(100),
gender varchar(100) default 'M'
);

create table books(
book_id int primary key auto_increment,
title varchar(100) not null,
author varchar(100) not null,
category varchar(100),
available_copies int default '1'
);

create table librarian(
librarian_id int primary key auto_increment,
name varchar(100) not null,
experience_years int default '0' 
);

create table borrow(
borrow_id int primary key auto_increment,
student_id int ,
book_id int,
librarian_id int,
borrow_date varchar(100) default date,
return_date varchar(100),
foreign key(student_id) references students(student_id),
foreign key(book_id) references books(book_id),
foreign key(librarian_id) references librarian(librarian_id)
);

select * from students,books,librarian,borrow;
select * from students;
select * from books;
select * from librarian;
select * from borrow

//part-3 a curd operation

insert into students(name,email,department,gender) values ('dinesh','dine1@mail.com','cse','M')
insert into books(title,author,category,available_copies) values('DBMS','robert','database',5)
insert into librarian(name,experience_years) values('vengat',default)
insert into borrow(student_id,book_id,librarian_id,return_date) values(1,1,1,"10-cot-2025")
update books set available_copies=3 where title='dbms'
delete from borrow where book_id=1

b.join queries--show which students borrowed which book

select students.name,books.title from borrow
join students on borrow.student_id=students.student_id
join books on borrow.book_id=books.book_id
			list all books borrowed with librarian name
select books.title,librarian.name from borrow
join librarian on librarian.librarian_id=borrow.librarian_id
join books on borrow.book_id=books.book_id
				show borrow histroy of a particular student
select students.name,books.title,borrow.borrow_date,borrow.return_date from borrow
join students on students.student_id=borrow.student_id
join books on books.book_id=borrow.book_id
where students.student_id=1

aggregate queries
count total books borrowed by each students
select students.name,count(borrow.book_id) from borrow
join students on students.student_id=borrow.student_id
group by borrow.student_id

find the most borrowed book (max)
select books.title,count(borrow.book_id) from borrow
join books on books.book_id=borrow.book_id
group by borrow.book_id
order by borrow.book_id desc

avg experience of librarians

select avg(experience_years) from librarian
group by experience_years

total count of students (count)
select count(*) from students

mini & max borrow dates for a specificbook
select min(borrow_date),max(borrow_date) from borrow
where book_id=1

				part 4 three sample entire table
insert into students(name,email,department,gender) value ('dk','dk12@gmail.com','cse','M'),('priya','priya12@gmail.com','IT','F')
,('sree','sree@gmail.com','IT','F')
insert into books(title,author,category,available_copies) values('operating system','smith','computer',10),
('digital market','morkel','cse',6),('python','keto van','cse',5)
insert into librarian(name,experience_years) values ('srinath',2),('sarathy',3),('kavin',7)
insert into borrow(student_id,book_id,librarian_id,return_date) values(2,2,2,'24-aug-2026'),(3,3,3,'11-nov-2025'),(4,4,4,'10-aug-2025')

				join queries
select * from books
inner join librarian on books.book_id=librarian.librarian_id 

select * from books
left join borrow on books.book_id=borrow.borrow_id 

select * from books
right join borrow on books.book_id=borrow.borrow_id 

select * from books
left join borrow on books.book_id=borrow.borrow_id 
union
select * from books
right join borrow on books.book_id=borrow.borrow_id 

select books.title,students.name from books
cross join students on books.book_id=students.student_id

select * from students where name like 'd%'
select name from students where name like 'd%'

--relationship
		one student many books
insert into  borrow(student_id,book_id) values(1,1),(1,2),(1,3)
 
---one librarian many borrow records
 insert into borrow(librarian_id,borrow_date) values (2,'today'),(2,'15-aug-2025'),(1,'today')
 
  many students to many books
  insert into borrow(student_id,book_id) values(1,3),(1,4),(1,2),(2,4),(3,4),(3,3)
  
  select students.student_id,books.book_id,librarian.librarian_id,students.name,students.department from borrow 
  right join students
  on students.student_id=borrow.student_id
  left join books
  on books.book_id=borrow.book_id
  left join librarian
  on librarian.librarian_id=borrow.librarian_id
  
  select student_id,count(borrow_date) as borrow_hitory from borrow
  group by student_id
