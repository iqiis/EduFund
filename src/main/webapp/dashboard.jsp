<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.edufund.model.User" %>
<%@ page import="com.edufund.model.PengajuanDana" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    boolean isAdmin = "ADMIN".equalsIgnoreCase(user.getRole());

    String flashError = (String) session.getAttribute("flashError");
    String flashSuccess = (String) session.getAttribute("flashSuccess");
    if (flashError != null) session.removeAttribute("flashError");
    if (flashSuccess != null) session.removeAttribute("flashSuccess");

    List<PengajuanDana> daftarPengajuan = (List<PengajuanDana>) request.getAttribute("daftarPengajuan");
    Long totalDisetujui = (Long) request.getAttribute("totalDisetujui");
    Long totalMenunggu = (Long) request.getAttribute("totalMenunggu");
    Long sisaLimit = (Long) request.getAttribute("sisaLimit");

    if (totalDisetujui == null) totalDisetujui = 0L;
    if (totalMenunggu == null) totalMenunggu = 0L;
    if (sisaLimit == null) sisaLimit = user.getPlafonMaksimal();

    NumberFormat rupiah = NumberFormat.getCurrencyInstance(new Locale("id", "ID"));
    rupiah.setMaximumFractionDigits(0);
%>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Dashboard - EduFund Portal</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>

<div class="d-flex">
  <!-- SIDEBAR -->
  <aside class="sidebar-nav d-none d-lg-flex flex-column justify-content-between p-3">
    <div>
      <div class="d-flex align-items-center gap-3 px-2 py-3 mb-3 border-bottom">
        <div class="bg-primary-soft p-2 rounded-3 text-primary-custom">
          <i class="bi bi-wallet2 fs-4"></i>
        </div>
        <div>
          <div class="fw-bold text-dark lh-1">EduFund</div>
          <small class="text-muted" style="font-size: 0.75rem;"><%= isAdmin ? "Panel Administrator" : "Education Financing" %></small>
        </div>
      </div>

      <nav class="nav flex-column gap-1">
        <button type="button" id="navRingkasan" onclick="switchTab('ringkasan')" class="nav-link nav-link-custom active border-0 bg-transparent text-start w-100">
          <i class="bi bi-grid-1x2-fill"></i>
          <span><%= isAdmin ? "Dashboard Verifikasi" : "Ringkasan Pendanaan" %></span>
        </button>
        <button type="button" id="navRiwayat" onclick="switchTab('riwayat')" class="nav-link nav-link-custom border-0 bg-transparent text-start w-100">
          <i class="bi bi-receipt-cutoff"></i>
          <span><%= isAdmin ? "Semua Pengajuan" : "Riwayat Pengajuan" %></span>
        </button>
        <% if (!isAdmin) { %>
        <button type="button" data-bs-toggle="modal" data-bs-target="#ajukanModal" class="nav-link nav-link-custom border-0 bg-transparent text-start w-100">
          <i class="bi bi-plus-circle"></i>
          <span>Ajukan Dana Baru</span>
        </button>
        <% } %>
        <button type="button" data-bs-toggle="modal" data-bs-target="#profilModal" class="nav-link nav-link-custom border-0 bg-transparent text-start w-100">
          <i class="bi bi-person-badge"></i>
          <span>Profil Akun</span>
        </button>
      </nav>
    </div>

    <div class="border-top pt-3">
      <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger w-100 rounded-3 d-flex align-items-center justify-content-center gap-2">
        <i class="bi bi-box-arrow-left"></i>
        <span>Keluar</span>
      </a>
    </div>
  </aside>

  <!-- MAIN CONTENT -->
  <div class="flex-fill">
    <!-- Top Navbar -->
    <header class="bg-white border-bottom px-4 py-3 d-flex justify-content-between align-items-center">
      <div class="d-flex align-items-center gap-2">
        <span class="fw-bold fs-5 d-lg-none text-primary-custom">EduFund</span>
        <span class="text-muted small d-none d-lg-inline"><%= user.getInstitusi() %> &bull; <%= isAdmin ? "Mode Administrator" : "Program Pendanaan Pendidikan" %></span>
      </div>

      <div class="d-flex align-items-center gap-3">
        <div class="text-end d-none d-sm-block">
          <div class="fw-bold small text-dark"><%= user.getNamaLengkap() %></div>
          <div class="text-muted" style="font-size: 0.75rem;">
            <%= isAdmin ? "Role: ADMIN" : user.getNim() + " &bull; " + user.getProgramStudi() %>
          </div>
        </div>
        <div class="bg-primary-custom text-white rounded-circle d-flex align-items-center justify-content-center fw-bold" style="width: 40px; height: 40px;">
          <%= user.getNamaLengkap().substring(0, 1).toUpperCase() %>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-outline-danger d-lg-none">
          <i class="bi bi-box-arrow-right"></i>
        </a>
      </div>
    </header>

    <main class="p-4">
      <% if (flashError != null) { %>
        <div class="alert alert-danger alert-dismissible fade show rounded-3 small" role="alert">
          <i class="bi bi-exclamation-triangle-fill me-1"></i> <%= flashError %>
          <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
      <% } %>
      <% if (flashSuccess != null) { %>
        <div class="alert alert-success alert-dismissible fade show rounded-3 small" role="alert">
          <i class="bi bi-check-circle-fill me-1"></i> <%= flashSuccess %>
          <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
      <% } %>

      <!-- SECTION RINGKASAN -->
      <div id="overviewArea">
        <div class="p-4 rounded-4 mb-4 text-white d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3"
             style="background: linear-gradient(135deg, #9f1239 0%, #be123c 100%);">
          <div>
            <span class="badge bg-white text-primary-custom rounded-pill mb-2">
              <%= isAdmin ? "ADMINISTRATOR EDUFUND" : "STATUS AKUN: TERVERIFIKASI" %>
            </span>
            <h3 class="fw-bold mb-1">Selamat Datang, <%= user.getNamaLengkap() %>!</h3>
            <% if (isAdmin) { %>
              <p class="mb-0 opacity-75 small">Kelola, periksa dokumen bukti PDF (evidence), dan proses pencairan pengajuan pendanaan mahasiswa.</p>
            <% } else { %>
              <p class="mb-0 opacity-75 small">Batas Kuota Bantuan Pendidikan Anda: <strong><%= rupiah.format(user.getPlafonMaksimal()) %></strong> &bull; Semester <%= user.getSemester() %></p>
            <% } %>
          </div>
          <% if (!isAdmin) { %>
            <button class="btn btn-light text-primary-custom fw-semibold rounded-3" data-bs-toggle="modal" data-bs-target="#ajukanModal">
              <i class="bi bi-plus-circle me-1"></i> Ajukan Pendanaan Baru
            </button>
          <% } %>
        </div>

        <!-- Kartu Statistik Pendanaan -->
        <div class="row g-3 mb-4">
          <div class="col-12 col-sm-6 <%= isAdmin ? "col-xl-4" : "col-xl-3" %>">
            <div class="stat-card p-3 d-flex align-items-center gap-3">
              <div class="stat-icon bg-success bg-opacity-10 text-success">
                <i class="bi bi-check-circle-fill"></i>
              </div>
              <div>
                <div class="text-muted small"><%= isAdmin ? "Total Dana Disetujui / Cair" : "Dana Disetujui / Cair" %></div>
                <div class="fw-bold fs-5"><%= rupiah.format(totalDisetujui) %></div>
              </div>
            </div>
          </div>

          <% if (!isAdmin) { %>
          <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card p-3 d-flex align-items-center gap-3">
              <div class="stat-icon bg-primary-soft text-primary-custom">
                <i class="bi bi-piggy-bank-fill"></i>
              </div>
              <div>
                <div class="text-muted small">Sisa Kuota Bantuan</div>
                <div class="fw-bold fs-5"><%= rupiah.format(sisaLimit) %></div>
              </div>
            </div>
          </div>
          <% } %>

          <div class="col-12 col-sm-6 <%= isAdmin ? "col-xl-4" : "col-xl-3" %>">
            <div class="stat-card p-3 d-flex align-items-center gap-3">
              <div class="stat-icon bg-warning bg-opacity-10 text-warning">
                <i class="bi bi-hourglass-split"></i>
              </div>
              <div>
                <div class="text-muted small">Menunggu Verifikasi</div>
                <div class="fw-bold fs-5"><%= rupiah.format(totalMenunggu) %></div>
              </div>
            </div>
          </div>

          <div class="col-12 col-sm-6 <%= isAdmin ? "col-xl-4" : "col-xl-3" %>">
            <div class="stat-card p-3 d-flex align-items-center gap-3">
              <div class="stat-icon bg-primary bg-opacity-10 text-primary">
                <i class="bi bi-file-earmark-text-fill"></i>
              </div>
              <div>
                <div class="text-muted small">Total Pengajuan</div>
                <div class="fw-bold fs-5"><%= daftarPengajuan != null ? daftarPengajuan.size() : 0 %> Pengajuan</div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- TABEL RIWAYAT / SEMUA PENGAJUAN -->
      <div id="riwayatSection" class="card border-0 shadow-sm rounded-4">
        <div class="card-header bg-white border-bottom py-3 px-4 d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3">
          <div>
            <h5 class="fw-bold mb-0"><%= isAdmin ? "Semua Pengajuan Masuk Mahasiswa" : "Riwayat Pengajuan Pendanaan" %></h5>
            <small class="text-muted">
              <%= isAdmin ? "Periksa dokumen bukti PDF (evidence) dan verifikasi status pengajuan" : "Pantau status verifikasi, dokumen bukti PDF, dan pencairan dana Anda" %>
            </small>
          </div>

          <div class="d-flex flex-wrap align-items-center gap-2">
            <select id="filterStatus" class="form-select form-select-sm" style="width: auto;" onchange="filterTable()">
              <option value="ALL">Semua Status</option>
              <option value="MENUNGGU VERIFIKASI">Menunggu Verifikasi</option>
              <option value="DISETUJUI">Disetujui</option>
              <option value="CAIR">Cair</option>
              <option value="DITOLAK">Ditolak</option>
            </select>
            <% if (!isAdmin) { %>
              <button class="btn btn-sm btn-primary-custom" data-bs-toggle="modal" data-bs-target="#ajukanModal">
                <i class="bi bi-plus-lg"></i> Ajukan Baru
              </button>
            <% } %>
          </div>
        </div>

        <div class="card-body p-0">
          <div class="table-responsive">
            <table class="table table-hover align-middle mb-0" id="tabelPengajuan">
              <thead class="table-light small text-uppercase text-muted">
                <tr>
                  <th class="ps-4">Kode Pengajuan</th>
                  <% if (isAdmin) { %><th>NIM Pemohon</th><% } %>
                  <th>Jenis Pendanaan</th>
                  <th>Nominal</th>
                  <th>Skema / Tenor</th>
                  <th>Keterangan & Evidence (PDF)</th>
                  <th>Status</th>
                  <th class="text-end pe-4">Aksi</th>
                </tr>
              </thead>
              <tbody>
                <%
                  if (daftarPengajuan != null && !daftarPengajuan.isEmpty()) {
                    for (PengajuanDana p : daftarPengajuan) {
                      String badgeClass = "bg-warning bg-opacity-10 text-warning border border-warning";
                      if ("CAIR".equals(p.getStatus())) {
                          badgeClass = "bg-success bg-opacity-10 text-success border border-success";
                      } else if ("DISETUJUI".equals(p.getStatus())) {
                          badgeClass = "bg-primary bg-opacity-10 text-primary border border-primary";
                      } else if ("DITOLAK".equals(p.getStatus())) {
                          badgeClass = "bg-danger bg-opacity-10 text-danger border border-danger";
                      }

                      String evRaw = p.getEvidence() != null ? p.getEvidence() : "";
                      String evLabel = evRaw;
                      String evFile = "";
                      if (evRaw.contains("|")) {
                          String[] parts = evRaw.split("\\|", 2);
                          evLabel = parts[0];
                          evFile = parts[1];
                      }
                %>
                <tr data-status="<%= p.getStatus() %>">
                  <td class="ps-4">
                    <div class="fw-bold text-primary-custom"><%= p.getKodePengajuan() %></div>
                    <small class="text-muted"><%= p.getTanggalPengajuan() %></small>
                  </td>
                  <% if (isAdmin) { %>
                    <td class="fw-semibold text-dark"><%= p.getUserNim() %></td>
                  <% } %>
                  <td class="fw-semibold text-dark"><%= p.getJenisPendanaan() %></td>
                  <td class="fw-bold text-dark"><%= rupiah.format(p.getNominal()) %></td>
                  <td>
                    <span class="badge bg-light text-dark border">
                      <%= p.getTenorBulan() == 1 ? "Hibah / 1x Cair" : "Cicilan " + p.getTenorBulan() + " Bulan" %>
                    </span>
                  </td>
                  <td>
                    <div class="small fw-semibold"><%= p.getSemesterTujuan() %></div>
                    <div class="small text-muted"><%= p.getKeterangan() != null ? p.getKeterangan() : "-" %></div>
                    <div class="mt-1">
                      <% if (!evFile.isEmpty()) { %>
                        <a href="${pageContext.request.contextPath}/uploads/evidence/<%= evFile %>" target="_blank"
                           class="badge bg-primary-soft text-primary-custom border border-danger-subtle text-decoration-none fw-semibold" style="font-size: 0.72rem;">
                          <i class="bi bi-file-earmark-pdf-fill me-1"></i><%= evLabel %> (Buka PDF)
                        </a>
                      <% } else { %>
                        <span class="badge bg-light text-muted border" style="font-size: 0.72rem;">
                          <i class="bi bi-paperclip me-1"></i><%= evLabel.isEmpty() || "-".equals(evLabel) ? "Tidak ada file" : evLabel %>
                        </span>
                      <% } %>
                    </div>
                  </td>
                  <td>
                    <span class="badge <%= badgeClass %> rounded-pill px-3 py-1" style="font-size: 0.72rem;">
                      <%= p.getStatus() %>
                    </span>
                  </td>
                  <td class="text-end pe-4">
                    <% if (isAdmin) { %>
                      <div class="btn-group btn-group-sm">
                        <form action="${pageContext.request.contextPath}/pengajuan" method="POST" class="d-inline">
                          <input type="hidden" name="action" value="status">
                          <input type="hidden" name="id" value="<%= p.getId() %>">
                          <input type="hidden" name="statusBaru" value="DISETUJUI">
                          <button type="submit" class="btn btn-outline-primary" title="Setujui"><i class="bi bi-check-lg"></i></button>
                        </form>
                        <form action="${pageContext.request.contextPath}/pengajuan" method="POST" class="d-inline ms-1">
                          <input type="hidden" name="action" value="status">
                          <input type="hidden" name="id" value="<%= p.getId() %>">
                          <input type="hidden" name="statusBaru" value="CAIR">
                          <button type="submit" class="btn btn-outline-success" title="Cairkan Dana"><i class="bi bi-cash-coin"></i></button>
                        </form>
                        <form action="${pageContext.request.contextPath}/pengajuan" method="POST" class="d-inline ms-1">
                          <input type="hidden" name="action" value="status">
                          <input type="hidden" name="id" value="<%= p.getId() %>">
                          <input type="hidden" name="statusBaru" value="DITOLAK">
                          <button type="submit" class="btn btn-outline-danger" title="Tolak"><i class="bi bi-x-lg"></i></button>
                        </form>
                      </div>
                    <% } else if ("MENUNGGU VERIFIKASI".equals(p.getStatus())) { %>
                      <form action="${pageContext.request.contextPath}/pengajuan" method="POST" class="d-inline"
                            onsubmit="return confirm('Batalkan pengajuan <%= p.getKodePengajuan() %>?');">
                        <input type="hidden" name="action" value="hapus">
                        <input type="hidden" name="id" value="<%= p.getId() %>">
                        <button type="submit" class="btn btn-sm btn-outline-danger rounded-3" title="Batalkan Pengajuan">
                          <i class="bi bi-x-circle"></i> Batal
                        </button>
                      </form>
                    <% } else { %>
                      <span class="text-muted small"><i class="bi bi-lock-fill"></i> Terkunci</span>
                    <% } %>
                  </td>
                </tr>
                <%
                    }
                  } else {
                %>
                <tr>
                  <td colspan="<%= isAdmin ? 8 : 7 %>" class="text-center py-5 text-muted">
                    <i class="bi bi-inbox fs-2 d-block mb-2 opacity-50"></i>
                    Belum ada data pengajuan pendanaan.
                    <% if (!isAdmin) { %>
                      <div class="mt-2">
                        <button class="btn btn-sm btn-primary-custom" data-bs-toggle="modal" data-bs-target="#ajukanModal">
                          <i class="bi bi-plus-circle me-1"></i> Buat Pengajuan Pertama
                        </button>
                      </div>
                    <% } %>
                  </td>
                </tr>
                <% } %>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </main>
  </div>
</div>

<!-- Modal Ajukan Pendanaan Baru (Khusus Mahasiswa, Upload PDF) -->
<% if (!isAdmin) { %>
<div class="modal fade" id="ajukanModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content rounded-4 border-0 shadow">
      <div class="modal-header border-bottom">
        <h5 class="modal-title fw-bold">Ajukan Pendanaan Pendidikan</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <form action="${pageContext.request.contextPath}/pengajuan" method="POST" enctype="multipart/form-data">
        <input type="hidden" name="action" value="tambah">
        <div class="modal-body">
          <div class="row g-3">
            <div class="col-12">
              <label class="form-label">Jenis Program Pendanaan</label>
              <select name="jenisPendanaan" class="form-select" required>
                <option value="Bantuan Biaya UKT / SPP">Bantuan Biaya UKT / SPP</option>
                <option value="Dana Riset & Tugas Akhir">Dana Riset & Tugas Akhir</option>
                <option value="Beasiswa Prestasi Akademik">Beasiswa Prestasi Akademik</option>
                <option value="Bantuan Perangkat & Praktikum">Bantuan Perangkat & Praktikum</option>
              </select>
            </div>
            <div class="col-md-7">
              <label class="form-label">Nominal Pengajuan (Rp)</label>
              <input type="number" name="nominal" class="form-control" min="500000" max="15000000" step="100000" value="3500000" required>
            </div>
            <div class="col-md-5">
              <label class="form-label">Skema Tenor</label>
              <select name="tenorBulan" class="form-select" required>
                <option value="1">Beasiswa / 1x Cair</option>
                <option value="3">Cicilan 3 Bulan (0%)</option>
                <option value="6">Cicilan 6 Bulan (0%)</option>
                <option value="12">Cicilan 12 Bulan</option>
              </select>
            </div>
            <div class="col-12">
              <label class="form-label">Semester Tujuan</label>
              <input type="text" name="semesterTujuan" class="form-control" value="Semester 5 (2026/2027)" required>
            </div>
            <div class="col-12">
              <label class="form-label">Jenis Dokumen Bukti (Evidence)</label>
              <select name="jenisEvidence" class="form-select" required>
                <option value="Slip Gaji Orang Tua">Slip Gaji Orang Tua / Wali</option>
                <option value="Surat Keterangan Tidak Mampu (SKTM)">Surat Keterangan Tidak Mampu (SKTM)</option>
                <option value="Proposal Riset / Tugas Akhir">Proposal Riset / Tugas Akhir</option>
                <option value="Transkrip Nilai & Sertifikat Prestasi">Transkrip Nilai & Sertifikat Prestasi</option>
                <option value="Tagihan Resmi UKT / SPP">Tagihan Resmi UKT / SPP</option>
              </select>
            </div>
            <div class="col-12">
              <label class="form-label">Unggah File Dokumen Evidence <span class="text-danger">(Wajib .PDF, Maks. 5MB)</span></label>
              <input type="file" name="fileEvidence" id="fileEvidence" class="form-control" accept=".pdf,application/pdf" required onchange="validatePdf(this)">
              <div class="form-text small">Hanya file berformat <strong>.pdf</strong> yang diterima oleh sistem.</div>
            </div>
            <div class="col-12">
              <label class="form-label">Alasan / Keterangan Pengajuan</label>
              <textarea name="keterangan" class="form-control" rows="2" placeholder="Jelaskan kebutuhan pendanaan pendidikan Anda..." required></textarea>
            </div>
          </div>
        </div>
        <div class="modal-footer border-top">
          <button type="button" class="btn btn-light rounded-3" data-bs-dismiss="modal">Batal</button>
          <button type="submit" class="btn btn-primary-custom">Kirim Pengajuan</button>
        </div>
      </form>
    </div>
  </div>
</div>
<% } %>

<!-- Modal Profil -->
<div class="modal fade" id="profilModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content rounded-4 border-0 shadow">
      <div class="modal-header border-bottom">
        <h5 class="modal-title fw-bold">Profil Pengguna EduFund</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <ul class="list-group list-group-flush">
          <li class="list-group-item d-flex justify-content-between">
            <span class="text-muted">Nama Lengkap</span>
            <span class="fw-semibold"><%= user.getNamaLengkap() %></span>
          </li>
          <li class="list-group-item d-flex justify-content-between">
            <span class="text-muted">Username</span>
            <span class="fw-semibold"><%= user.getUsername() %></span>
          </li>
          <li class="list-group-item d-flex justify-content-between">
            <span class="text-muted">NIM / ID</span>
            <span class="fw-semibold"><%= user.getNim() %></span>
          </li>
          <li class="list-group-item d-flex justify-content-between">
            <span class="text-muted">Email</span>
            <span class="fw-semibold"><%= user.getEmail() %></span>
          </li>
          <li class="list-group-item d-flex justify-content-between">
            <span class="text-muted">Role</span>
            <span class="badge bg-primary-soft text-primary-custom"><%= user.getRole() %></span>
          </li>
          <% if (!isAdmin) { %>
          <li class="list-group-item d-flex justify-content-between">
            <span class="text-muted">Batas Kuota Bantuan</span>
            <span class="fw-bold text-primary-custom"><%= rupiah.format(user.getPlafonMaksimal()) %></span>
          </li>
          <% } %>
        </ul>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function switchTab(tab) {
    const overview = document.getElementById('overviewArea');
    const navRingkasan = document.getElementById('navRingkasan');
    const navRiwayat = document.getElementById('navRiwayat');

    if (tab === 'riwayat') {
      overview.style.display = 'none';
      navRingkasan.classList.remove('active');
      navRiwayat.classList.add('active');
    } else {
      overview.style.display = 'block';
      navRiwayat.classList.remove('active');
      navRingkasan.classList.add('active');
    }
  }

  function filterTable() {
    const selected = document.getElementById('filterStatus').value;
    const rows = document.querySelectorAll('#tabelPengajuan tbody tr[data-status]');
    rows.forEach(row => {
      if (selected === 'ALL' || row.getAttribute('data-status') === selected) {
        row.style.display = '';
      } else {
        row.style.display = 'none';
      }
    });
  }

  function validatePdf(input) {
    if (input.files && input.files[0]) {
      const file = input.files[0];
      if (!file.name.toLowerCase().endsWith('.pdf')) {
        alert('Format file tidak valid! Harap pilih dokumen berformat .PDF saja.');
        input.value = '';
      } else if (file.size > 5 * 1024 * 1024) {
        alert('Ukuran file maksimal adalah 5 MB.');
        input.value = '';
      }
    }
  }
</script>
</body>
</html>