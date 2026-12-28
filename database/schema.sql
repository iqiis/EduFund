DROP DATABASE IF EXISTS db_edufund;
CREATE DATABASE db_edufund CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_edufund;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nim VARCHAR(20) NOT NULL UNIQUE,
    username VARCHAR(50) NOT NULL UNIQUE,
    nama_lengkap VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    institusi VARCHAR(120) NOT NULL,
    program_studi VARCHAR(100) NOT NULL,
    semester INT DEFAULT 5,
    plafon_maksimal BIGINT DEFAULT 15000000,
    role ENUM('MAHASISWA', 'ADMIN') DEFAULT 'MAHASISWA',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE program_beasiswa (
    id_program INT AUTO_INCREMENT PRIMARY KEY,
    nama_program VARCHAR(150) NOT NULL,
    kategori VARCHAR(50) NOT NULL,
    nominal_dana DECIMAL(15,2) NOT NULL,
    kuota_total INT NOT NULL,
    kuota_tersisa INT NOT NULL,
    minimal_semester INT NOT NULL DEFAULT 1,
    minimal_ipk DECIMAL(3,2) NOT NULL DEFAULT 0.00,
    status_aktif TINYINT(1) NOT NULL DEFAULT 1,
    tanggal_buka DATE NULL,
    tanggal_tutup DATE NULL,
    created_by_nim VARCHAR(20) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_program_admin FOREIGN KEY (created_by_nim) REFERENCES users(nim)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE pengajuan_dana (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kode_pengajuan VARCHAR(25) NOT NULL UNIQUE,
    user_nim VARCHAR(20) NOT NULL,
    program_id INT NULL,
    jenis_pendanaan VARCHAR(80) NOT NULL,
    nominal BIGINT NOT NULL,
    tenor_bulan INT DEFAULT 1,
    semester_tujuan VARCHAR(30) NOT NULL,
    keterangan TEXT,
    status ENUM('DISETUJUI', 'MENUNGGU VERIFIKASI', 'CAIR', 'DITOLAK') DEFAULT 'MENUNGGU VERIFIKASI',
    tanggal_pengajuan DATE NOT NULL,
    CONSTRAINT fk_pengajuan_user FOREIGN KEY (user_nim) REFERENCES users(nim)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_pengajuan_program FOREIGN KEY (program_id) REFERENCES program_beasiswa(id_program)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

INSERT INTO users (nim, username, nama_lengkap, email, password, institusi, program_studi, semester, plafon_maksimal, role)
VALUES
('ADM-001', 'admin', 'Administrator EduFund', 'admin@edufund.id', 'admin123', 'Telkom University Purwokerto', 'Manajemen Pendanaan', 0, 0, 'ADMIN'),
('103132430011', 'balqis', 'Balqis Awaluna Rahmah', 'balqisawaluna@gmail.com', 'balqis123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA'),
('103132430004', 'isna', 'Isna Farhah Umami', 'isnaumami24@gmail.com', 'isna123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA'),
('103132400006', 'indy', 'Anindya Sukma Dwiyanda', 'anindyasd@gmail.com', 'indy123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA'),
('103132400020', 'calya', 'Calya Alesita Putri Irawan', 'calyaalesita@gmail.com', 'calya123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA'),
('103132400025', 'abid', 'Andi Abid', 'abid@gmail.com', 'abid123', 'Telkom University Purwokerto', 'S1 Sains Data', 5, 15000000, 'MAHASISWA');

INSERT INTO program_beasiswa (
    nama_program, kategori, nominal_dana, kuota_total, kuota_tersisa,
    minimal_semester, minimal_ipk, status_aktif, tanggal_buka, tanggal_tutup, created_by_nim
)
VALUES
('Bantuan UKT Semester Genap', 'UKT/SPP', 5000000.00, 50, 50, 2, 3.00, 1, '2026-01-10', '2026-03-01', 'ADM-001'),
('Hibah Riset Tugas Akhir', 'Hibah Riset', 10000000.00, 20, 20, 5, 3.25, 1, '2026-02-01', '2026-04-15', 'ADM-001');