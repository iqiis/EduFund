<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Masuk - EduFund | Portal Pendanaan Pendidikan</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>

<div class="container-fluid min-vh-100 d-flex p-0">
  <div class="row g-0 flex-fill">

    <!-- PANEL KIRI: Branding EduFund -->
    <aside class="col-lg-5 col-xl-6 d-none d-lg-flex flex-column justify-content-between p-5 brand-aside">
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

      <div class="my-auto py-4" style="max-width: 500px;">
        <span class="badge badge-campus rounded-pill px-3 py-2 mb-3">
          SOLUSI PENDANAAN PENDIDIKAN
        </span>
        <h1 class="fw-bold display-6 text-dark mb-3" style="letter-spacing: -0.02em;">
          Wujudkan Pendidikan Tinggi Tanpa Hambatan Biaya.
        </h1>
        <p class="text-secondary fs-6 lh-base mb-4">
          Ajukan bantuan biaya UKT/SPP, dana riset tugas akhir, dan program beasiswa pendidikan dengan proses transparan dan terintegrasi langsung dengan institusi.
        </p>

        <!-- Pilihan Akun Terdaftar -->
        <div class="bg-white bg-opacity-85 p-3 rounded-4 border border-white shadow-sm">
          <div class="d-flex align-items-center gap-2 mb-2">
            <i class="bi bi-people-fill text-primary-custom"></i>
            <span class="fw-semibold small text-dark">Klik untuk Isi Otomatis Username Terdaftar:</span>
          </div>
          <div class="d-flex flex-wrap gap-2">
            <button type="button" class="btn btn-sm btn-dark rounded-pill px-3" onclick="fillAccount('admin', 'admin123')">admin</button>
            <button type="button" class="btn btn-sm btn-outline-danger rounded-pill px-3" onclick="fillAccount('balqis', 'balqis123')">balqis</button>
            <button type="button" class="btn btn-sm btn-outline-danger rounded-pill px-3" onclick="fillAccount('isna', 'isna123')">isna</button>
            <button type="button" class="btn btn-sm btn-outline-danger rounded-pill px-3" onclick="fillAccount('indy', 'indy123')">indy</button>
            <button type="button" class="btn btn-sm btn-outline-danger rounded-pill px-3" onclick="fillAccount('calya', 'calya123')">calya</button>
            <button type="button" class="btn btn-sm btn-outline-danger rounded-pill px-3" onclick="fillAccount('abid', 'abid123')">abid</button>
          </div>
        </div>
      </div>

      <div class="small text-muted">
        &copy; 2026 EduFund Indonesia &bull; Mitra Pendanaan Pendidikan Telkom University
      </div>
    </aside>

    <!-- PANEL KANAN: Form Login -->
    <main class="col-12 col-lg-7 col-xl-6 d-flex flex-column align-items-center justify-content-center p-4 p-sm-5">
      
      <div class="d-flex d-lg-none align-items-center gap-2 mb-4">
        <div class="bg-white p-2 rounded-3 shadow-sm border">
          <i class="bi bi-wallet2 fs-5 text-primary-custom"></i>
        </div>
        <span class="fw-bold fs-5">EduFund</span>
      </div>

      <div class="login-card p-4 p-sm-5">
        <div class="mb-4">
          <h2 class="fw-bold fs-4 mb-1">Masuk ke Akun EduFund</h2>
          <p class="text-muted small mb-0">Masukkan Username yang terdaftar untuk melanjutkan.</p>
        </div>

        <%
          String errorMsg = (String) request.getAttribute("errorMessage");
          String lastUser = (String) request.getAttribute("lastUsername");
          if (errorMsg != null) {
        %>
          <div class="alert alert-danger d-flex align-items-center gap-2 py-2 px-3 rounded-3 small" role="alert">
            <i class="bi bi-exclamation-circle-fill"></i>
            <div><%= errorMsg %></div>
          </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/login" method="POST">
          
          <div class="mb-3">
            <label for="username" class="form-label">Username</label>
            <div class="input-group">
              <span class="input-group-text bg-light border-end-0 text-muted" style="border-radius: 0.75rem 0 0 0.75rem; border: 1.5px solid #e2e8f0;">
                <i class="bi bi-person"></i>
              </span>
              <input 
                type="text" 
                class="form-control border-start-0 ps-1" 
                id="username" 
                name="username" 
                value="<%= lastUser != null ? lastUser : "" %>"
                placeholder="Masukkan username" 
                required 
                autofocus
              />
            </div>
          </div>

          <div class="mb-3">
            <div class="d-flex justify-content-between align-items-center">
              <label for="password" class="form-label">Kata Sandi</label>
              <a href="#" class="text-decoration-none small fw-semibold text-primary-custom">Lupa sandi?</a>
            </div>
            <div class="input-group">
              <span class="input-group-text bg-light border-end-0 text-muted" style="border-radius: 0.75rem 0 0 0.75rem; border: 1.5px solid #e2e8f0;">
                <i class="bi bi-lock"></i>
              </span>
              <input 
                type="password" 
                class="form-control border-start-0 border-end-0 ps-1" 
                id="password" 
                name="password" 
                placeholder="Masukkan kata sandi" 
                required 
              />
              <button 
                class="btn btn-light border-start-0 text-muted" 
                type="button" 
                id="togglePassword"
                style="border-radius: 0 0.75rem 0.75rem 0; border: 1.5px solid #e2e8f0;"
                aria-label="Tampilkan kata sandi"
              >
                <i class="bi bi-eye" id="toggleIcon"></i>
              </button>
            </div>
          </div>

          <div class="form-check mb-4">
            <input class="form-check-input" type="checkbox" id="rememberMe" name="rememberMe" checked>
            <label class="form-check-label small text-muted" for="rememberMe">
              Ingat sesi saya di perangkat ini
            </label>
          </div>

          <button type="submit" class="btn btn-primary-custom w-100 d-flex align-items-center justify-content-center gap-2">
            <span>Masuk ke EduFund</span>
            <i class="bi bi-arrow-right"></i>
          </button>
        </form>

        <hr class="my-4 text-muted opacity-25">

        <p class="text-center small text-muted mb-0">
          Butuh bantuan pengajuan dana? <a href="#" class="text-decoration-none fw-semibold text-primary-custom">Hubungi Layanan EduFund</a>
        </p>
      </div>

    </main>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
<script>
  function fillAccount(user, pass) {
    document.getElementById('username').value = user;
    document.getElementById('password').value = pass;
  }
</script>
</body>
</html>