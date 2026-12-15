package com.edufund.controller;

import com.edufund.dao.PengajuanDAO;
import com.edufund.model.PengajuanDana;
import com.edufund.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@WebServlet("/pengajuan")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1 MB
        maxFileSize = 1024 * 1024 * 5, // Maksimal 5 MB
        maxRequestSize = 1024 * 1024 * 10 // Maksimal 10 MB
)
public class PengajuanServlet extends HttpServlet {
    private final PengajuanDAO pengajuanDAO = new PengajuanDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("currentUser");
        boolean isAdmin = "ADMIN".equalsIgnoreCase(user.getRole());

        String action = request.getParameter("action");

        if ("tambah".equals(action) && !isAdmin) {
            Part filePart = request.getPart("fileEvidence");
            String originalFileName = (filePart != null && filePart.getSubmittedFileName() != null)
                    ? Paths.get(filePart.getSubmittedFileName()).getFileName().toString()
                    : "";

            // Validasi server-side: wajib file .pdf
            if (originalFileName.isEmpty() || !originalFileName.toLowerCase().endsWith(".pdf")) {
                session.setAttribute("flashError", "Gagal: Dokumen bukti (evidence) wajib berupa file format .PDF!");
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }

            // Simpan file PDF ke folder uploads/evidence di webapp
            String uploadDirPath = getServletContext().getRealPath("") + File.separator + "uploads" + File.separator
                    + "evidence";
            File uploadDir = new File(uploadDirPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            String savedFileName = user.getNim() + "_" + System.currentTimeMillis() + "_"
                    + originalFileName.replaceAll("\\s+", "_");
            filePart.write(uploadDirPath + File.separator + savedFileName);

            String jenisEv = request.getParameter("jenisEvidence");

            PengajuanDana p = new PengajuanDana();
            p.setUserNim(user.getNim());
            p.setJenisPendanaan(request.getParameter("jenisPendanaan"));
            p.setNominal(Long.parseLong(request.getParameter("nominal")));
            p.setTenorBulan(Integer.parseInt(request.getParameter("tenorBulan")));
            p.setSemesterTujuan(request.getParameter("semesterTujuan"));
            p.setKeterangan(request.getParameter("keterangan"));
            // Simpan format "Jenis Dokumen|nama_file_tersimpan.pdf"
            p.setEvidence(jenisEv + "|" + savedFileName);

            pengajuanDAO.tambahPengajuan(p);
            session.setAttribute("flashSuccess", "Pengajuan dan dokumen PDF berhasil dikirim!");
        } else if ("hapus".equals(action) && !isAdmin) {
            int id = Integer.parseInt(request.getParameter("id"));
            pengajuanDAO.hapusPengajuan(id, user.getNim());
        } else if ("status".equals(action) && isAdmin) {
            int id = Integer.parseInt(request.getParameter("id"));
            String statusBaru = request.getParameter("statusBaru");
            pengajuanDAO.updateStatus(id, statusBaru);
        }

        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}