create database QuanLySinhVien;
use QuanLySinhVien;

create table Class(
     ClassName varchar(60) not null,
     StartDate datetime not null,
     Status bit
); 

create table Student(
	 StudentId int not null auto_increment primary key,
     StudentName varchar(30) not null,
     Address varchar(50),
     Phone varchar(20),
     Status bit,
     ClassId int not null,
     foreign key(ClassId) references Class(ClassId)
);

CREATE TABLE Subject(

         SubId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,

         SubName VARCHAR(30) NOT NULL,

         Credit TINYINT NOT NULL DEFAULT 1 CHECK ( Credit >= 1 ),

         Status BIT DEFAULT 1

);

create table Mark(
     MarkId int not null auto_increment primary key,
     SubId int not null,
     StudentId int not null,
     Mark float default 0 check(Mark between 0 and 100),
     ExamTimes tinyint default 1,
     unique(SubId, StudentId),
     foreign key(SubId) references Subject (SubId),
     foreign key(StudentId) references Student (StudentId)
);     

           
     