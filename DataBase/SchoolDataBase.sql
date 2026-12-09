SELECT DB_NAME() AS TenDatabase;

CREATE TABLE NamHoc (
    MaNamHoc NVARCHAR(10) NOT NULL PRIMARY KEY,
    TenNamHoc NVARCHAR(20) NOT NULL UNIQUE,
    NgayBatDau DATE NOT NULL,
    NgayKetThuc DATE NOT NULL,
    CHECK (NgayKetThuc > NgayBatDau)
);

CREATE TABLE TaiKhoan (
    TaiKhoanID UNIQUEIDENTIFIER NOT NULL
        DEFAULT NEWSEQUENTIALID() PRIMARY KEY,
    TenDangNhap VARCHAR(50) NOT NULL UNIQUE,
    MatKhau NVARCHAR(500) NOT NULL,
    VaiTro NVARCHAR(20) NOT NULL
        CHECK (VaiTro IN (
            N'Admin',
            N'Giáo viên',
            N'Phụ huynh',
            N'Ban giám hiệu'
        )),
    HoatDong BIT NOT NULL DEFAULT 1
);

CREATE TABLE GiaoVien (
    MaGiaoVien NVARCHAR(10) NOT NULL PRIMARY KEY,
    TaiKhoanID UNIQUEIDENTIFIER NOT NULL UNIQUE,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE NOT NULL,
    GioiTinh NVARCHAR(3) NOT NULL
        CHECK (GioiTinh IN (N'Nam', N'Nữ')),
    ChuyenMon NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(11) NOT NULL
        CHECK (
            LEN(SoDienThoai) IN (10, 11)
            AND SoDienThoai NOT LIKE '%[^0-9]%'
        ),
    Email NVARCHAR(100) NULL,
    DiaChi NVARCHAR(200) NOT NULL,
    TrangThai NVARCHAR(20) NOT NULL DEFAULT N'Đang công tác'
        CHECK (TrangThai IN (N'Đang công tác', N'Đã nghỉ')),

    FOREIGN KEY (TaiKhoanID) REFERENCES TaiKhoan(TaiKhoanID)
);

CREATE TABLE PhuHuynh (
    MaPhuHuynh NVARCHAR(10) NOT NULL PRIMARY KEY,
    TaiKhoanID UNIQUEIDENTIFIER NULL,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE NULL,
    GioiTinh NVARCHAR(3) NOT NULL
        CHECK (GioiTinh IN (N'Nam', N'Nữ')),
    NgheNghiep NVARCHAR(100) NULL,
    Email NVARCHAR(100) NULL,
    DiaChi NVARCHAR(200) NOT NULL,
    SoDienThoai VARCHAR(11) NOT NULL
        CHECK (
            LEN(SoDienThoai) IN (10, 11)
            AND SoDienThoai NOT LIKE '%[^0-9]%'
        ),

    FOREIGN KEY (TaiKhoanID) REFERENCES TaiKhoan(TaiKhoanID)
);

CREATE UNIQUE INDEX UX_PhuHuynh_TaiKhoan
ON PhuHuynh(TaiKhoanID)
WHERE TaiKhoanID IS NOT NULL;

CREATE TABLE BanGiamHieu (
    MaBGH NVARCHAR(10) NOT NULL PRIMARY KEY,
    TaiKhoanID UNIQUEIDENTIFIER NOT NULL UNIQUE,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE NOT NULL,
    GioiTinh NVARCHAR(3) NOT NULL
        CHECK (GioiTinh IN (N'Nam', N'Nữ')),
    ChucVu NVARCHAR(50) NOT NULL,
    SoDienThoai VARCHAR(11) NOT NULL
        CHECK (
            LEN(SoDienThoai) IN (10, 11)
            AND SoDienThoai NOT LIKE '%[^0-9]%'
        ),
    Email NVARCHAR(100) NULL,
    DiaChi NVARCHAR(200) NOT NULL,

    FOREIGN KEY (TaiKhoanID) REFERENCES TaiKhoan(TaiKhoanID)
);

CREATE TABLE NhomTuoi (
    MaNhomTuoi NVARCHAR(10) NOT NULL PRIMARY KEY,
    TenNhomTuoi NVARCHAR(50) NOT NULL,
    ThoiLuongToiThieu INT NOT NULL,
    ThoiLuongToiDa INT NOT NULL,
    CHECK (
        ThoiLuongToiThieu > 0
        AND ThoiLuongToiDa >= ThoiLuongToiThieu
    )
);

INSERT INTO NhomTuoi
    (MaNhomTuoi, TenNhomTuoi, ThoiLuongToiThieu, ThoiLuongToiDa)
VALUES
    (N'NT', N'Nhà trẻ', 15, 20),
    (N'MAM', N'Mẫu giáo nhỏ', 20, 25),
    (N'CHOI', N'Mẫu giáo nhỡ', 25, 30),
    (N'LA', N'Mẫu giáo lớn', 30, 35);

CREATE TABLE Lop (
    MaLop UNIQUEIDENTIFIER NOT NULL
        DEFAULT NEWSEQUENTIALID() PRIMARY KEY,
    TenLop NVARCHAR(50) NOT NULL,
    BacHoc NVARCHAR(20) NOT NULL
        CHECK (BacHoc IN (N'Mầm non', N'Tiểu học')),
    MaNamHoc NVARCHAR(10) NOT NULL,
    KhoiLop NVARCHAR(20) NOT NULL,
    MaNhomTuoi NVARCHAR(10) NULL,
    SiSo INT NOT NULL DEFAULT 0 CHECK (SiSo >= 0),
    PhongHoc NVARCHAR(20) NOT NULL,
    MaGiaoVien NVARCHAR(10) NOT NULL,

    UNIQUE (MaNamHoc, BacHoc, TenLop),
    UNIQUE (MaNamHoc, PhongHoc),
    UNIQUE (MaLop, MaNamHoc),

    FOREIGN KEY (MaNamHoc) REFERENCES NamHoc(MaNamHoc),
    FOREIGN KEY (MaNhomTuoi) REFERENCES NhomTuoi(MaNhomTuoi),
    FOREIGN KEY (MaGiaoVien) REFERENCES GiaoVien(MaGiaoVien)
);

CREATE TABLE HocSinh (
    MaHS NVARCHAR(10) NOT NULL PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE NOT NULL,
    GioiTinh NVARCHAR(3) NOT NULL
        CHECK (GioiTinh IN (N'Nam', N'Nữ')),
    DiaChi NVARCHAR(200) NOT NULL,
    MaBo NVARCHAR(10) NULL,
    MaMe NVARCHAR(10) NULL,
    NgayNhapHoc DATE NOT NULL,
    TrangThai NVARCHAR(20) NOT NULL DEFAULT N'Đang theo học'
        CHECK (TrangThai IN (
            N'Đang theo học',
            N'Chuyển trường',
            N'Thôi học',
            N'Đã hoàn thành'
        )),

    CHECK (NgayNhapHoc >= NgaySinh),
    CHECK (MaBo IS NULL OR MaMe IS NULL OR MaBo <> MaMe),

    FOREIGN KEY (MaBo) REFERENCES PhuHuynh(MaPhuHuynh),
    FOREIGN KEY (MaMe) REFERENCES PhuHuynh(MaPhuHuynh)
);

CREATE TABLE HocSinh_Lop (
    MaHS NVARCHAR(10) NOT NULL,
    MaLop UNIQUEIDENTIFIER NOT NULL,
    MaNamHoc NVARCHAR(10) NOT NULL,
    NgayVaoLop DATE NOT NULL,
    NgayRoiLop DATE NULL,

    PRIMARY KEY (MaHS, MaLop),
    CHECK (NgayRoiLop IS NULL OR NgayRoiLop >= NgayVaoLop),

    FOREIGN KEY (MaHS) REFERENCES HocSinh(MaHS),
    FOREIGN KEY (MaLop, MaNamHoc) REFERENCES Lop(MaLop, MaNamHoc)
);

CREATE UNIQUE INDEX UX_HocSinh_LopDangHoc
ON HocSinh_Lop(MaHS, MaNamHoc)
WHERE NgayRoiLop IS NULL;

CREATE TABLE MonHoc (
    MaMonHoc NVARCHAR(10) NOT NULL PRIMARY KEY,
    TenMonHoc NVARCHAR(100) NOT NULL,
    BacHoc NVARCHAR(20) NOT NULL
        CHECK (BacHoc IN (N'Mầm non', N'Tiểu học')),
    MoTa NVARCHAR(500) NULL
);

CREATE TABLE LichHoc (
    MaLichHoc INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaLop UNIQUEIDENTIFIER NOT NULL,
    MaMonHoc NVARCHAR(10) NOT NULL,
    MaGiaoVien NVARCHAR(10) NOT NULL,
    Thu INT NOT NULL CHECK (Thu BETWEEN 2 AND 8),
    TietHoc INT NOT NULL CHECK (TietHoc > 0),
    GioBatDau TIME(0) NOT NULL,
    GioKetThuc TIME(0) NOT NULL,
    GhiChu NVARCHAR(500) NULL,

    CHECK (GioKetThuc > GioBatDau),
    UNIQUE (MaLop, Thu, TietHoc),

    FOREIGN KEY (MaLop) REFERENCES Lop(MaLop),
    FOREIGN KEY (MaMonHoc) REFERENCES MonHoc(MaMonHoc),
    FOREIGN KEY (MaGiaoVien) REFERENCES GiaoVien(MaGiaoVien)
);
GO


SELECT table_name 
FROM information_schema.tables 
WHERE table_type = 'BASE TABLE';
