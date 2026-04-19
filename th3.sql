create database if not exists school_db;
use school_db;

-- Xóa bảng cũ để tránh lỗi khi chạy lại
drop table if exists Students;

-- Tạo bảng Students
create table Students (
    StudentId int primary key,
    FullName varchar(100),
    Major varchar(50),
    Gpa float
);

-- Thêm dữ liệu mẫu
insert into Students (StudentId, FullName, Major, Gpa) 
values
(101, 'Lê Quốc Bảo', 'IT', 8.5),
(102, 'Trần Mai Phương', 'Design', 7.2),
(103, 'Nguyễn Văn Tuấn', 'IT', 9.1),
(104, 'Phạm Hải Yến', 'Design', 8.8),
(105, 'Hoàng Minh Trí', 'Marketing', 7.5);

-- Truy vấn toàn bộ dữ liệu và sắp xếp theo Gpa 
select * 
from Students
order by Gpa;

drop database school_db;

-- Truy vấn và sắp xếp Gpa giảm dần 
select * 
from Students
order by Gpa desc;

-- Truy vấn và sắp xếp Gpa tăng dần
select * 
from Students
order by Gpa asc;