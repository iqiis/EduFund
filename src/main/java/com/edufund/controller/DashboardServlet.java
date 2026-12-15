package com.edufund.controller;

import com.edufund.dao.PengajuanDAO;
import com.edufund.model.PengajuanDana;
import com.edufund.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private final PengajuanDAO pengajuanDAO = new PengajuanDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("currentUser");
        boolean isAdmin = "ADMIN".equalsIgnoreCase(user.getRole());

        List<PengajuanDana> daftarPengajuan = isAdmin
                ? pengajuanDAO.getAllPengajuan()
                : pengajuanDAO.getByUserNim(user.getNim());

        long totalDisetujui = 0;
        long totalMenunggu = 0;
        for (PengajuanDana p : daftarPengajuan) {
            if ("DISETUJUI".equals(p.getStatus()) || "CAIR".equals(p.getStatus())) {
                totalDisetujui += p.getNominal();
            } else if ("MENUNGGU VERIFIKASI".equals(p.getStatus())) {
                totalMenunggu += p.getNominal();
            }
        }

        long sisaLimit = isAdmin ? 0L : Math.max(0, user.getPlafonMaksimal() - totalDisetujui);

        request.setAttribute("daftarPengajuan", daftarPengajuan);
        request.setAttribute("totalDisetujui", totalDisetujui);
        request.setAttribute("totalMenunggu", totalMenunggu);
        request.setAttribute("sisaLimit", sisaLimit);
        request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
    }
}
