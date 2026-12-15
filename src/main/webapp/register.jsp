<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Daftar Akun - EduFund | Portal Pendanaan Pendidikan</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>

<div class="container-fluid min-vh-100 d-flex p-0">
  <div class="row g-0 flex-fill">

    <!-- PANEL KIRI: Branding EduFund -->
    <aside class="col-lg-5 col-xl-5 d-none d-lg-flex flex-column justify-content-between p-5 brand-aside">
      <div>
        <div class="d-flex align-items-center gap-3">
          <div class="bg-white p-2 rounded-3 shadow-sm d-flex align-items-center justify-content-center" style="width: 48px; height: 48px;">
            <i class="bi bi-wallet2 fs-4 text-primary-custom"></i>
          </div>
          <div>
            <span class="fw-bold d-block fs-5 text-dark">EduFund</span>
            <small class="text-muted fw-medium">Telkom University Education Financing</small>
          </div>
        </div>
      </div>

      <div class="my-auto py-4" style="max-width: 460px;">
        <span class="badge badge-campus rounded-pill px-3 py-2 mb-3">
          REGISTRASI MAHASISWA
        </span>
        <h1 class="fw-bold h2 text-dark mb-3" style="letter-spacing: -0.02em;">
          Mulai Ajukan Bantuan Pendanaan Pendidikan Anda.
        </h1>
        <p class="text-secondary small lh-base mb-0">
          Daftarkan akun mahasiswa aktif Anda untuk mengakses fasilitas bantuan UKT/SPP, hibah riset tugas akhir, dan program beasiswa prestasi dengan kuota awal hingga Rp15.000.000.
        </p>
      </div>

      <div class="small text-muted">
        &copy; 2026 EduFund Indonesia &bull; Mitra Pendanaan Pendidikan Telkom University
      </div>
    </aside>

    <!-- PANEL KANAN: Form Registrasi -->
    <main class="col-12 col-lg-7 col-xl-7 d-flex flex-column align-items-center justify-content-center p-4 p-sm-5">
      
      <div class="d-flex d-lg-none align-items-center gap-2 mb-4">
        <div class="bg-white p-2 rounded-3 shadow-sm border">
          <i class="bi bi-wallet2 fs-5 text-primary-custom"></i>
        </div>
        <span class="fw-bold fs-5">EduFund</span>
      </div>

      <div class="login-card p-4 p-sm-5" style="max-width: 540px;">
        <div class="mb-4">
          <h2 class="fw-bold fs-4 mb-1">Buat Akun Mahasiswa</h2>
          <p class="text-muted small mb-0">Lengkapi data akademik berikut untuk mendaftar di EduFund.</p>
        </div>

        <%
          String errorMsg = (String) request.getAttribute("errorMessage");
          if (errorMsg != null) {
        %>
          <div class="alert alert-danger d-flex align-items-center gap-2 py-2 px-3 rounded-3 small" role="alert">
            <i class="bi bi-exclamation-circle-fill"></i>
            <div><%= errorMsg %></div>
          </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/register" method="POST">
          <div class="row g-3">
            <div class="col-12">
              <label for="namaLengkap" class="form-label">Nama Lengkap</label>
              <input type="text" class="form-control" id="namaLengkap" name="namaLengkap" placeholder="Contoh: Raka Pratama Putra" required>
            </div>

            <div class="col-md-6">
              <label for="nim" class="form-label">NIM</label>
              <input type="text" class="form-control" id="nim" name="nim" placeholder="Contoh: 103132430099" required>
            </div>

            <div class="col-md-6">
              <label for="username" class="form-label">Username</label>
              <input type="text" class="form-control" id="username" name="username" placeholder="Contoh: raka" required>
            </div>

            <div class="col-12">
              <label for="email" class="form-label">Email Aktif</label>
              <input type="email" class="form-control" id="email" name="email" placeholder="nama@student.telkomuniversity.ac.id" required>
            </div>

            <div class="col-md-8">
              <label for="programStudi" class="form-label">Program Studi</label>
              <input type="text" class="form-control" id="programStudi" name="programStudi" value="S1 Sains Data" required>
            </div>

            <div class="col-md-4">
              <label for="semester" class="form-label">Semester</label>
              <input type="number" class="form-control" id="semester" name="semester" min="1" max="14" value="5" required>
            </div>

            <div class="col-12">
              <label for="institusi" class="form-label">Institusi / Kampus</label>
              <input type="text" id="institusi" name="institusi" value="Telkom University Purwokerto" class="form-control" readonly onkeydown="return false;" onpaste="return false;" />

            <div class="col-md-6">
              <label for="password" class="form-label">Kata Sandi</label>
              <input type="password" class="form-control" id="password" name="password" placeholder="Minimal 6 karakter" required>
            </div>

            <div class="col-md-6">
              <label for="confirmPassword" class="form-label">Ulangi Kata Sandi</label>
              <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="Ulangi kata sandi" required>
            </div>
          </div>

          <button type="submit" class="btn btn-primary-custom w-100 d-flex align-items-center justify-content-center gap-2 mt-4">
            <span>Daftar Akun EduFund</span>
            <i class="bi bi-person-plus"></i>
          </button>
        </form>

        <hr class="my-4 text-muted opacity-25">

        <p class="text-center small text-muted mb-0">
          Sudah memiliki akun? 
          <a href="${pageContext.request.contextPath}/login" class="text-decoration-none fw-semibold text-primary-custom">Masuk Sekarang</a>
        </p>
      </div>

    </main>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>