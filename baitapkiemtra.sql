create database kiemtrathuchanhsession4;
use kiemtrathuchanhsession4;

create table Reader (
       reader_id int auto_increment primary key ,
       reader_name varchar(100) not null,
       phone varchar(15) unique,
       register_date date default (current_date)
);
create table Book (
       book_id int primary key ,
       book_title varchar(150) not null,
       author varchar(100),
       publish_year int, check(publish_year >= 1900)
);

create table Borrow (
        reader_id int,
        book_id int,
        borrow_date date default(current_date) ,
        return_date date,
        
         PRIMARY KEY (reader_id ,book_id ),

    -- Khóa ngoại
    FOREIGN KEY (reader_id) REFERENCES Reader(reader_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);
-- 1.	Thêm cột email (VARCHAR(100), UNIQUE) vào bảng Reader
alter table Reader add email VARCHAR(100) ;


-- 2.	Sửa kiểu dữ liệu cột author thành VARCHAR(150)
alter table Book modify author VARCHAR(150) ;

-- 3.	Thêm ràng buộc để return_date lớn hơn hoặc bằng borrow_date




select * from Reader;
insert into Reader(reader_id,reader_name,phone,email,register_date)
values
('1','Nguyen Van An','0901234567','an.nguyen@gmail.com','2024-09-01'),
('2','Trần Thị Bình','0912345678','binh.tran@gmail.com','2024-09-05'),
('3','Lê Minh Châu','0923456789','chau.le@gmail.com','2024-09-10');

select * from Book;
insert into Book(book_id,book_title,author,publish_year)
values
('101','Lập trình C căn bản','Nguyễn Văn A','2018'),
('102','Cơ sở dữ liệu','Trần Thị B','2020'),
('103','Lập trình Java','Lê Minh C','2019'),
('104','Hệ quản trị MySQL','Phạm Văn D','2021');


select * from Borrow;
insert into Book(reader_id,	book_id	,borrow_date,return_date)
values
('1','101','2024-09-15',NULL),
('1','102','2024-09-15','2024-09-25'),
('2','103','2024-09-18',NULL);

-- cap nhat du lieu
-- ●	Cập nhật return_date thành 2024-10-01 cho tất cả các lượt mượn có reader_id = 1
-- Cập nhật năm xuất bản (publish_year) thành 2023 cho các sách có publish_year >= 2021
UPDATE Borrow SET publish_year = 2023 WHERE publish_year >=2021;
-- xoa du lieu các lượt mượn sách có borrow_date < '2024-09-18'
DELETE FROM Borrow
WHERE borrow_date < '2024-09-18';
-- Truy vấn dữ liệu Viết các câu SELECT lấy ra dữ liệu ở 3 bảng.
select *from Reader;
select *from Book;
select *from Borrow;

