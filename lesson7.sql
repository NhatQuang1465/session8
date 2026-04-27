CREATE TABLE lesson7.KhachHang (

    id SERIAL PRIMARY KEY,

    ma_kh VARCHAR(20) UNIQUE NOT NULL,

    ho_ten VARCHAR(100) NOT NULL,

    trang_thai VARCHAR(20) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT NOW()

);

-- Bảng tài khoản (3 triệu records - mỗi KH có thể nhiều TK)

CREATE TABLE lesson7.TaiKhoan (

    id SERIAL PRIMARY KEY,

    ma_tk VARCHAR(20) UNIQUE NOT NULL,

    khach_hang_id INTEGER REFERENCES lesson7.KhachHang(id),

    so_du DECIMAL(15,2) DEFAULT 0.00,

    loai_tk VARCHAR(50) DEFAULT 'THUONG',

    trang_thai VARCHAR(20) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT NOW()

);

-- Bảng giao dịch (20 triệu records)

CREATE TABLE lesson7.GiaoDich (

    id SERIAL PRIMARY KEY,

    ma_gd VARCHAR(30) UNIQUE NOT NULL,

    tai_khoan_id INTEGER REFERENCES lesson7.TaiKhoan(id),

    loai_gd VARCHAR(20) NOT NULL, -- 'CHUYEN_TIEN', 'RUT_TIEN', 'GUI_TIEN'

    so_tien DECIMAL(15,2) NOT NULL,

    tai_khoan_doi_tac INTEGER, -- Dùng cho chuyển tiền

    noi_dung TEXT,

    trang_thai VARCHAR(20) DEFAULT 'PENDING',

    created_at TIMESTAMP DEFAULT NOW()

);

-- Bảng lịch sử số dư

CREATE TABLE lesson7.LichSuSoDu (

    id SERIAL PRIMARY KEY,

    tai_khoan_id INTEGER REFERENCES lesson7.TaiKhoan(id),

    so_du_truoc DECIMAL(15,2),

    so_du_sau DECIMAL(15,2),

    thoi_gian TIMESTAMP DEFAULT NOW()

);

CREATE OR REPLACE PROCEDURE chuyen_tien(
    p_ma_tk_nguoi_gui VARCHAR,
    p_ma_tk_nguoi_nhan VARCHAR, 
    p_so_tien DECIMAL,
    p_noi_dung TEXT DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
DECLARE
  
    v_id_gui INT;
    v_id_nhan INT;

    v_so_du_gui DECIMAL;
    v_so_du_nhan DECIMAL;

    v_trang_thai_gui VARCHAR;
    v_trang_thai_nhan VARCHAR;
BEGIN

END;
$$