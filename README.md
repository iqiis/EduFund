# EduFund - Portal Pendanaan Pendidikan (Bootstrap 5 + Java JSP/Servlet + JDBC)

Aplikasi web lengkap **EduFund** untuk pengajuan bantuan biaya UKT/SPP, dana riset tugas akhir, dan beasiswa pendidikan menggunakan **Bootstrap 5**, **Java Servlet (Jakarta EE / Tomcat 10+)**, **JSP**, dan **MySQL JDBC**.

## Akun Terdaftar (Admin & Mahasiswa)
| Role | Nama | Username | NIM / Kode | Password |
| :--- | :--- | :--- | :--- | :--- |
| **ADMIN** | Administrator EduFund | `admin` | `ADM-001` | `admin123` |
| **MAHASISWA** | Balqis Awaluna Rahmah | `balqis` | `103132430011` | `balqis123` |
| **MAHASISWA** | Isna Farhah Umami | `isna` | `103132430004` | `isna123` |
| **MAHASISWA** | Anindya Sukma Dwiyanda | `indy` | `103132400006` | `indy123` |
| **MAHASISWA** | Calya Alesita Putri Irawan | `calya` | `103132400020` | `calya123` |
| **MAHASISWA** | Abid Pratama | `abid` | `103132400025` | `abid123` |

## Alur Penggunaan (Mulai dari 0 Pengajuan)
1. Tabel `pengajuan_dana` dimulai dalam kondisi kosong (`0` pengajuan).
2. Login sebagai salah satu mahasiswa (misal `balqis`, `isna`, `indy`, `calya`, atau `abid`), lalu klik **Ajukan Pendanaan Baru**.
3. Logout dan login sebagai **Admin** (`admin` / `admin123`) untuk memverifikasi pengajuan masuk (**Setujui**, **Cairkan Dana**, atau **Tolak**).
