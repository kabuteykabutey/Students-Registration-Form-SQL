CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY,
    subject_tittle VARCHAR(50)
);

CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(20),
	subject_id INT,
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

CREATE TABLE Classes (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(10),
	teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(50),
    gender VARCHAR(10),
    email VARCHAR(50) UNIQUE,
	class_id INT,
    FOREIGN KEY (class_id) REFERENCES Classes(class_id)
);

INSERT INTO Subjects (subject_id, subject_tittle) VALUES (1, 'Mathematics');
INSERT INTO Subjects (subject_id, subject_tittle) VALUES (2, 'Science');
INSERT INTO Subjects (subject_id, subject_tittle) VALUES (3, 'English');

INSERT INTO Teachers (teacher_id, teacher_name, subject_id) VALUES (1001, 'kamado', 1);
INSERT INTO Teachers (teacher_id, teacher_name, subject_id) VALUES (1002, 'hamzah', 2);
INSERT INTO Teachers (teacher_id, teacher_name, subject_id) VALUES (1003, 'jeremu', 3);

INSERT INTO Classes (class_id, class_name, teacher_id) VALUES (1, 'rose', 1001);
INSERT INTO Classes (class_id, class_name, teacher_id) VALUES (2, 'lily', 1002);
INSERT INTO Classes (class_id, class_name, teacher_id) VALUES (3, 'sunflower', 1003);

INSERT INTO Students (student_id, full_name, gender, email, class_id)
VALUES (1, 'Osei katey', 'Male', 'osei@gmail.com', 1);

INSERT INTO Students (student_id, full_name, gender, email, class_id)
VALUES (2, 'abdul kawey', 'Male', 'kawey@gmail.com', 2);

INSERT INTO Students (student_id, full_name, gender, email, class_id)
VALUES (3, 'kim Agyeman', 'Female', 'agyeman@gmail.com', 1);

INSERT INTO Students (student_id, full_name, gender, email, class_id)
VALUES (4, 'Osima kaoey', 'Male', 'osima@gmail.com', 3);

INSERT INTO Students (student_id, full_name, gender, email, class_id)
VALUES (5, 'Osei kay', 'Male', 'kay@gmail.com', 2);

SELECT * FROM Students;
SELECT * FROM Classes;
SELECT * FROM Teachers;
SELECT * FROM Subjects;
--selecting class and students
select class_id,full_name from students;
--selecting teacher and subject they teach
select teacher_name, subject_id from teachers;
--displaying each class and subjects alphabetical order
select * from subjects order by subject_tittle asc
nulls last;
--counting the total number of students in each class
select class_id, count(*) AS
student_count_each_class
from students group by class_id
order by student_count_each_class desc;
--displaying all students and their class with the teachers
select s.full_name,c.class_name, t.teacher_name
from students s join classes c 
on s.class_id = c.class_id
join teachers t on c.teacher_id = t.teacher_id;
-- each class and the subject the teacher handles
-- i need to perfect this side of the code
select c.class_name, s.subject_id,
t.teacher_name from classes c
join teachers t on  c.teacher_id = t.teacher_id
join subjects s on t.subject_id = s.subject_id
order by c.class_name;
--list of all students taught by their class teacher
select s.full_name, c.class_name,
t.teacher_name, sub.subject_tittle
from students s
join classes c on s.class_id = c.class_id
join teachers t on c.teacher_id = t.teacher_id
join subjects sub on t.subject_id =sub.subject_id
order by s.full_name, class_name;
--change a students email
update students
set email ='katey@gmail.com'
where student_id= 1;
update students
set email ='abdul@gmail.com'
where student_id= 2;
update students
set email ='kim@gmail.com'
where student_id= 3;
update students
set email ='kaoey@gmail.com'
where student_id= 4;
 select * from students;
--updating class of teachers
update classes
set teacher_id = 1001
where class_name = 'lily';

update classes
set teacher_id = 1002
where class_name = 'sunflower';
select * from classes
--delete any one student record
delete from students where student_id = 2;
select * from students;
--adding data of birth column to students table
alter table students add column date_of_birth
varchar(30);

--creating new table
create table Exams(
	exam_id int primary key ,
	student_id INT,
	FOREIGN KEY (student_id) REFERENCES Students(student_id),
	subject_id INT,
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id),
	score int
);
select * from Exams
--insert 3 exam scores and show student names with their scores
INSERT INTO Exams (exam_id, student_id,subject_id, score)
VALUES (2001, 5, 1, 50);
INSERT INTO Exams (exam_id, student_id,subject_id, score)
VALUES (2002, 3, 2, 60);
INSERT INTO Exams (exam_id, student_id,subject_id, score)
VALUES (2003, 4, 3, 95);
select * from Exams
