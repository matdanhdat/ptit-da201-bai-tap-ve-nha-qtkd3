-- bài 1 
create database ss11;
use ss11;
-- Tạo bảng Sách

CREATE TABLE Sach (

    id_sach INT PRIMARY KEY,

    ten_sach NVARCHAR(255),

    tac_gia NVARCHAR(100),

    gia_ban DECIMAL(10, 2)

);



-- Tạo bảng Chi Tiết Đơn Hàng

CREATE TABLE ChiTietDonHang (

    id_chi_tiet INT PRIMARY KEY,

    id_don_hang INT,

    id_sach INT,
    foreign key (id_sach) references Sach(id_sach),

    so_luong INT

);



-- Chèn dữ liệu mẫu

INSERT INTO Sach (id_sach, ten_sach, tac_gia, gia_ban) VALUES

(101, N'Đắc Nhân Tâm', N'Dale Carnegie', 120000),

(102, N'Nhà Giả Kim', N'Paulo Coelho', 95000),

(103, N'Muôn Kiếp Nhân Sinh', N'Nguyên Phong', 150000),

(104, N'Tư Duy Nhanh và Chậm', N'Daniel Kahneman', 250000);



INSERT INTO ChiTietDonHang (id_chi_tiet, id_don_hang, id_sach, so_luong) VALUES

(1, 501, 102, 1),

(2, 501, 103, 2),

(3, 502, 101, 1),

(4, 503, 102, 3);





-- Nhiệm vụ:

-- 1 Xây dựng báo cáo cơ bản: Viết truy vấn INNER JOIN 
-- để hiển thị id_don_hang, ten_sach, so_luong và gia_ban cho tất cả các mặt hàng đã được bán.

-- 2 Tính toán doanh thu theo dòng: Mở rộng truy vấn trên
-- Thêm một cột tính toán mới có tên là doanh_thu_dong, được tính bằng so_luong * gia_ban.

-- 3 Xác định giao dịch giá trị nhất: Sắp xếp kết quả của báo cáo cuối cùng theo 
-- cột doanh_thu_dong giảm dần để người quản lý có thể thấy ngay những dòng sản phẩm mang 
-- lại doanh thu cao nhất trong một lần bán.
select ctdh.id_don_hang,s.ten_sach,ctdh.so_luong,s.gia_ban,(so_luong*gia_ban) `doanh_thu_dong` 
from chitietdonhang ctdh 
join sach s on ctdh.id_sach = s.id_sach
order by doanh_thu_dong desc;
-- bài 2
-- Tạo bảng Khách Hàng

CREATE TABLE KhachHang (

    id_khach_hang INT PRIMARY KEY,

    ho_ten NVARCHAR(100),

    email VARCHAR(100)

);



-- Tạo bảng Giao Dịch

CREATE TABLE GiaoDich (

    id_giao_dich INT PRIMARY KEY,

    id_khach_hang INT,
    foreign key (id_khach_hang) references KhachHang(id_khach_hang),

    ngay_giao_dich DATE,

    so_tien DECIMAL(10, 2)

);



-- Chèn dữ liệu mẫu

INSERT INTO KhachHang (id_khach_hang, ho_ten, email) VALUES

(1, N'Nguyễn Văn An', 'an.nguyen@email.com'),

(2, N'Trần Thị Bình', 'binh.tran@email.com'),

(3, N'Lê Minh Cường', 'cuong.le@email.com'),

(4, N'Phạm Thị Dung', 'dung.pham@email.com');



INSERT INTO GiaoDich (id_giao_dich, id_khach_hang, ngay_giao_dich, so_tien) VALUES

(1001, 1, '2023-10-25', 150000),

(1002, 3, '2023-10-26', 95000),

(1003, 1, '2023-10-28', 210000);



-- Nhiệm vụ:
-- 1 Tạo báo cáo hoạt động tổng thể: Viết truy vấn 
-- LEFT JOIN để hiển thị ho_ten, email của TẤT CẢ khách hàng cùng với 
-- id_giao_dich và so_tien của họ.
-- 2 Trích xuất danh sách khách hàng tích cực: 
-- Từ truy vấn trên, hãy lọc để lấy danh sách những khách hàng đã có giao dịch 
-- (id_giao_dich IS NOT NULL). 
-- Sắp xếp danh sách này theo so_tien giảm dần để tìm ra những người chi tiêu nhiều nhất.
-- Trích xuất danh sách khách hàng chưa hoạt động:
-- Cũng từ truy vấn gốc, hãy lọc để lấy danh sách những khách hàng chưa từng có giao dịch
-- (id_giao_dich IS NULL). Đây là danh sách cho chiến dịch "Chúng tôi nhớ bạn".
select kh.ho_ten,kh.email,gd.id_giao_dich,gd.so_tien 
from khachhang kh
left join giaodich  gd on kh.id_khach_hang = gd.id_khach_hang
where id_giao_dich is not null
order by so_tien desc;
select kh.ho_ten,kh.email,gd.id_giao_dich,gd.so_tien 
from khachhang kh
left join giaodich  gd on kh.id_khach_hang = gd.id_khach_hang
where id_giao_dich is null;
--  bài 3
CREATE TABLE NhanVien (

    id_nhan_vien INT PRIMARY KEY,

    ho_ten NVARCHAR(100),

    chuc_vu NVARCHAR(100),

    id_quan_ly INT

);



-- Chèn dữ liệu mẫu

INSERT INTO NhanVien (id_nhan_vien, ho_ten, chuc_vu, id_quan_ly) VALUES

(1, N'Nguyễn Thị Mai', N'Giám đốc dự án', NULL),

(2, N'Trần Văn Hùng', N'Trưởng nhóm Kỹ thuật', 1),

(3, N'Lê Bảo Anh', N'Lập trình viên Senior', 2),

(4, N'Phạm Minh Tuấn', N'Lập trình viên Junior', 2),

(5, N'Vũ Thu Trang', N'Trưởng nhóm Kiểm thử', 1);





-- Nhiệm vụ:

-- Tạo sơ đồ báo cáo cơ bản: Viết truy vấn SELF JOIN để hiển thị 3 cột: TenNhanVien, ChucVuNhanVien, TenQuanLy.
-- Xem chi tiết một nhóm: Sửa đổi truy vấn trên để chỉ hiển thị những nhân viên báo cáo cho người quản lý có tên là 'Trần Văn Hùng'.
-- Tạo báo cáo phân cấp chi tiết: Viết một truy vấn mới để hiển thị 4 cột: 
-- TenNhanVien, ChucVuNhanVien, TenQuanLy, và ChucVuQuanLy. Báo cáo này cung cấp cái nhìn đầy đủ nhất về mối quan hệ công việc.
select nv.ho_ten`họ tên nhân viên`,nv.chuc_vu`chức vụ nhân viên`,ql.ho_ten`họ ten quản lý`,ql.chuc_vu`chức vụ quản lý` from nhanvien nv 
left join nhanvien ql 
on nv.id_quan_ly = ql.id_nhan_vien
where ql.ho_ten = N'Trần Văn Hùng';
-- bài 4
-- Tạo bảng Sản Phẩm

CREATE TABLE SanPham (

    id_san_pham VARCHAR(10) PRIMARY KEY,

    ten_san_pham NVARCHAR(255),

    danh_muc NVARCHAR(100)

);



-- Tạo bảng Kho Hàng

CREATE TABLE KhoHang (

    id_kho INT PRIMARY KEY,

    id_san_pham VARCHAR(10),
    foreign key (id_san_pham) references SanPham(id_san_pham),

    so_luong_ton INT

);



-- Chèn dữ liệu mẫu

INSERT INTO SanPham (id_san_pham, ten_san_pham, danh_muc) VALUES

('SP001', N'Điện thoại iPhone 15', N'Điện tử'),

('SP002', N'Laptop Dell XPS', N'Điện tử'),

('SP003', N'Nồi chiên không dầu Philips', N'Gia dụng');



INSERT INTO KhoHang (id_kho, id_san_pham, so_luong_ton) VALUES

(1, 'SP001', 50),

(2, 'SP003', 120),

(3, 'SP004', 30),

(4, 'SP005', 15);



-- Nhiệm vụ:

-- Tạo báo cáo kiểm toán tổng thể: Viết truy vấn RIGHT JOIN để lấy TẤT CẢ các bản ghi từ KhoHang và thông tin tương ứng từ SanPham
--  Hiển thị id_kho, id_san_pham (từ bảng KhoHang), so_luong_ton, và ten_san_pham.
-- Lập danh sách tồn kho hợp lệ: Từ báo cáo trên, lọc ra những dòng có thông tin sản phẩm hợp lệ (ten_san_pham IS NOT NULL)
-- Đây là danh sách hàng hóa sẵn sàng để bán.
-- Lập danh sách tồn kho cần xử lý: Cũng từ báo cáo tổng thể, lọc ra những dòng không có thông tin sản phẩm (ten_san_pham IS NULL)
-- Đây là danh sách "dữ liệu rác" cần gửi cho bộ phận liên quan để điều tra.
select kh.id_kho`mã kho`,kh.so_luong_ton`số lượng hàng tồn`,sp.ten_san_pham`tên sản phảm` 
from sanpham sp right join khohang kh on sp.id_san_pham = kh.id_san_pham
where ten_san_pham IS NOT NULL;
select kh.id_kho`mã kho`,kh.so_luong_ton`số lượng hàng tồn`,sp.ten_san_pham`tên sản phảm` 
from sanpham sp right join khohang kh on sp.id_san_pham = kh.id_san_pham
where ten_san_pham IS NULL;
--  bài 5
-- Tạo bảng Nhà Cung Cấp

CREATE TABLE NhaCungCap (

    id_ncc INT PRIMARY KEY,

    ten_ncc NVARCHAR(100)

);



-- Tạo bảng Sản Phẩm

CREATE TABLE SanPham1 (

    id_sp INT PRIMARY KEY,

    ten_sp NVARCHAR(100),

    id_ncc INT,
    foreign key (id_ncc) references NhaCungCap (id_ncc)

);



-- Tạo bảng Chi Tiết Đơn Hàng

CREATE TABLE ChiTietDonHang1 (

    id_don_hang INT,

    id_sp INT,

    so_luong INT,

    PRIMARY KEY (id_don_hang, id_sp)

);



-- Chèn dữ liệu mẫu

INSERT INTO NhaCungCap (id_ncc, ten_ncc) VALUES (1, N'Vinamilk'), (2, N'Orion'), (3, N'Acecook');

INSERT INTO SanPham1  (id_sp, ten_sp, id_ncc) VALUES (101, N'Sữa tươi tiệt trùng', 1), (102, N'Sữa chua Probi', 1), (201, N'Bánh Chocopie', 2), (301, N'Mì Hảo Hảo', 3);

INSERT INTO ChiTietDonHang1 (id_don_hang, id_sp, so_luong) VALUES (1001, 101, 5), (1001, 301, 10), (1002, 201, 3), (1003, 102, 12), (1003, 101, 4);



-- Nhiệm vụ:

-- Tạo báo cáo bán hàng tổng quan: Viết truy vấn kết hợp cả 3 bảng để hiển thị id_don_hang, ten_sp, ten_ncc, và so_luong.
-- Phân tích một nhà cung cấp cụ thể: Dựa trên báo cáo trên, lọc ra tất cả các giao dịch chỉ liên quan đến nhà cung cấp 'Vinamilk'.
-- Xác định sản phẩm chủ lực: Sửa đổi truy vấn ở nhiệm vụ 2
-- sắp xếp kết quả theo so_luong bán ra giảm dần. Điều này giúp xác định sản phẩm nào của Vinamilk đang được bán với số lượng lớn nhất trong các giao dịch.
SELECT 
    sp1.ten_sp,
    ncc.ten_ncc,
    COUNT(DISTINCT ctdh1.id_don_hang) as so_don_hang,
    SUM(ctdh1.so_luong) as tong_so_luong_ban,
    AVG(ctdh1.so_luong) as so_luong_trung_binh
FROM ChiTietDonHang1 ctdh1
INNER JOIN SanPham1 sp1 ON ctdh1.id_sp = sp1.id_sp
INNER JOIN NhaCungCap ncc ON sp1.id_ncc = ncc.id_ncc
WHERE ncc.ten_ncc = N'Vinamilk'
GROUP BY sp1.ten_sp, ncc.ten_ncc
ORDER BY tong_so_luong_ban DESC;
-- bai 6
-- Tạo bảng Khách Hàng

CREATE TABLE KhachHang1 (

    id_kh INT PRIMARY KEY,

    ho_ten NVARCHAR(100),

    kenh_dang_ky NVARCHAR(50),

    id_nguoi_gioi_thieu INT

);

 

-- Chèn dữ liệu mẫu

INSERT INTO KhachHang1 (id_kh, ho_ten, kenh_dang_ky, id_nguoi_gioi_thieu) VALUES

(1, N'An', 'Facebook Ads', NULL),

(2, N'Bình', N'Chi nhánh', NULL),

(3, N'Cường', N'Bạn bè giới thiệu', 1),

(4, N'Dũng', 'Google Ads', NULL),

(5, N'Giang', N'Bạn bè giới thiệu', 2),

(6, N'Hương', N'Bạn bè giới thiệu', 1);

 -- Nhiệm vụ:

-- Xác định nguồn gốc của người giới thiệu: Viết truy vấn `SELF JOIN` để tạo báo cáo gồm 3 cột: `NguoiDuocGioiThieu`, `NguoiGioiThieu`, và `KenhCuaNguoiGioiThieu`.
-- Phân tích hiệu quả của kênh 'Facebook Ads': Từ báo cáo trên, hãy lọc để chỉ hiển thị những khách hàng mới được giới thiệu bởi những người mà ban đầu đến từ kênh 'Facebook Ads'. Báo cáo này giúp đánh giá ROI của kênh Facebook không chỉ qua khách hàng trực tiếp mà còn qua khách hàng gián tiếp.
-- Phân tích hiệu quả của kênh 'Chi nhánh': Tương tự, hãy viết một truy vấn khác để chỉ hiển thị những khách hàng mới được giới thiệu bởi những người mà ban đầu đến từ kênh 'Chi nhánh'.
-- Câu hỏi tư duy (trả lời trong comment SQL): Dựa vào kết quả của nhiệm vụ 2 và 3, kênh nào (`Facebook Ads` hay `Chi nhánh`) dường như tạo ra những người giới thiệu tích cực hơn trong tập dữ liệu mẫu này? Tại sao?
SELECT 
    k1.ho_ten AS NguoiDuocGioiThieu,
    k2.ho_ten AS NguoiGioiThieu,
    k2.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM KhachHang1 k1
INNER JOIN KhachHang1 k2 ON k1.id_nguoi_gioi_thieu = k2.id_kh
WHERE k2.kenh_dang_ky = N'Chi nhánh';
-- bài 7
use sakila;
SELECT 
    f.title AS Ten_Phim,
    c.name AS The_Loai,
    COUNT(i.inventory_id) AS So_Luong_Dia,
    f.rental_rate AS Gia_Thue,
    f.replacement_cost AS Chi_Phi_Thay_The
FROM film f
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category c ON fc.category_id = c.category_id
INNER JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL
GROUP BY f.film_id, f.title, c.name, f.rental_rate, f.replacement_cost
ORDER BY f.replacement_cost DESC, So_Luong_Dia DESC;
-- bài 8
SELECT 
    CONCAT(c1.first_name, ' ', c1.last_name) AS Ten_Khach_Hang_1,
    CONCAT(c2.first_name, ' ', c2.last_name) AS Ten_Khach_Hang_2,
    c1.email AS Email_Khach_Hang_1,
    ci.city AS Ten_Thanh_Pho
FROM 
    customer c1
INNER JOIN 
    customer c2 
    ON c1.customer_id < c2.customer_id  -- Loại bỏ trùng lặp và tự kết nối
INNER JOIN 
    address a1 ON c1.address_id = a1.address_id
INNER JOIN 
    address a2 ON c2.address_id = a2.address_id
INNER JOIN 
    city ci ON a1.city_id = ci.city_id
WHERE 
    a1.city_id = a2.city_id  -- Chỉ lấy các cặp cùng thành phố
ORDER BY 
    Ten_Thanh_Pho, Ten_Khach_Hang_1;
    -- bài9
    WITH PotentialMarket AS (
    -- Ma trận thị trường tiềm năng: Tất cả tổ hợp thể loại-quốc gia
    SELECT 
        ctry.country AS Ten_Quoc_Gia,
        cat.name AS Ten_The_Loai
    FROM category cat
    CROSS JOIN country ctry
),

ActualPerformance AS (
    -- Hiệu suất thực tế: Số lượt thuê theo thể loại và quốc gia
    SELECT 
        co.country AS Ten_Quoc_Gia,
        cat.name AS Ten_The_Loai,
        COUNT(*) AS Tong_So_Luot_Thue
    FROM rental r
    INNER JOIN inventory i ON r.inventory_id = i.inventory_id
    INNER JOIN film f ON i.film_id = f.film_id
    INNER JOIN film_category fc ON f.film_id = fc.film_id
    INNER JOIN category cat ON fc.category_id = cat.category_id
    INNER JOIN customer cu ON r.customer_id = cu.customer_id
    INNER JOIN address a ON cu.address_id = a.address_id
    INNER JOIN city ci ON a.city_id = ci.city_id
    INNER JOIN country co ON ci.country_id = co.country_id
    GROUP BY co.country, cat.name
)

-- Báo cáo tổng hợp với khoảng trống thị trường
SELECT 
    pm.Ten_Quoc_Gia,
    pm.Ten_The_Loai,
    COALESCE(ap.Tong_So_Luot_Thue, 0) AS Tong_So_Luot_Thue,
    -- Phân loại cơ hội
    CASE 
        WHEN ap.Tong_So_Luot_Thue IS NULL THEN 'CƠ HỘI LỚN'
        WHEN ap.Tong_So_Luot_Thue < 100 THEN 'CÓ TIỀM NĂNG'
        ELSE 'THỊ TRƯỜNG ỔN ĐỊNH'
    END AS Danh_Gia_Co_Hoi
FROM PotentialMarket pm
LEFT JOIN ActualPerformance ap 
    ON pm.Ten_Quoc_Gia = ap.Ten_Quoc_Gia 
    AND pm.Ten_The_Loai = ap.Ten_The_Loai
ORDER BY 
    Tong_So_Luot_Thue ASC,
    pm.Ten_Quoc_Gia,
    pm.Ten_The_Loai;
