use db_k24_cntt01_session05;

select * from students;

-- Hiển thị số sinh viên của mỗi lớp, thông tin gồm: mã lớp, tên lớp, số sinh viên
select c.class_id, c.class_name, count(s.class_id) as 'total_students' 
from classes c left join students s on c.class_id=s.class_id
group by c.class_id;


-- dữ liệu bảng exam
select * from exam;

-- Hiển thị điểm trung bình của mỗi sinh viên
-- Thông tin gồm: mã sinh viên, họ tên, tên lớp, điểm trung bình

/*
	Phân tích:
    1. Mã sinh viên, họ tên lấy từ bảng sinh viên (students)
    2. Tên lớp lấy từ bảng lớp học (classes) -> join 2 bảng với nhau, có cột chung nên join được
    3. Điểm trung bình:
		- Lấy từ bảng điểm (exam)  
        - Dùng hàm avg() để tính trung bình
        - Nhóm theo mã sinh viên
        
        -> Bảng điểm có số lần thi vì vậy phải lọc ra lần thi cuối cùng theo
        mỗi môn của mỗi sinh viên
        
        -> Phải join 3 bảng: lớp học, sinh viên, bảng điểm
*/
select s.stu_id,s.full_name,c.class_name, avg(ex.mark) as 'Average_mark'
from students s join classes c on s.class_id = c.class_id join
(select ex1.* from exam ex1 join
(select stu_id, subject_id, max(times) as times from exam
group by stu_id, subject_id) ex2 on ex1.stu_id = ex2.stu_id
and ex1.subject_id = ex2.subject_id and ex1.times = ex2.times) ex
on s.stu_id = ex.stu_id
group by ex.stu_id;

-- Hiển thị điểm trung bình như trên, nhưng thêm vào cột kết quả
-- có thêm tổng điểm và tổng số môn của mỗi sinh viên
select s.stu_id,s.full_name,c.class_name, avg(ex.mark) as 'Average_mark',
sum(ex.mark) as 'Total_mark', count(*) as 'Total_subjects'
from students s join classes c on s.class_id = c.class_id join
(select ex1.* from exam ex1 join
(select stu_id, subject_id, max(times) as times from exam
group by stu_id, subject_id) ex2 on ex1.stu_id = ex2.stu_id
and ex1.subject_id = ex2.subject_id and ex1.times = ex2.times) ex
on s.stu_id = ex.stu_id
group by ex.stu_id;

-- Lấy ngày tháng hiện tại:
select now() as 'Ngày hôm nay';

select current_date() as 'Ngày hôm nay';

-- Viết lại tổng số sinh viên của các lớp theo truy vấn lồng
select c.class_id, c.class_name, (select count(*) from students 
where class_id = c.class_id) as 'Total_students' from classes c;

-- Hiển thông tin các sinh viên của lớp Lập trình viên 01 k24 Hà Nội
-- Thông tin gồm: Mã sinh viên, họ tên, tên lớp
-- Cách 1: Sử dụng join giữa 2 bảng 
select s.stu_id, s.full_name, c.class_name from students s 
join classes c on s.class_id = c.class_id
where c.class_id = 'hn-k24-cntt01';

-- Cách 2: Truy vấn lồng
select stu_id,full_name,(select class_name from classes where
class_id = students.class_id) as 'class_name' from students 
where class_id = 'hn-k24-cntt01';

