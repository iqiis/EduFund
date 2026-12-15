package com.edufund.controller;

import com.edufund.dao.UserDAO;
import com.edufund.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("currentUser") != null) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String namaLengkap = request.getParameter("namaLengkap");
        String nim = request.getParameter("nim");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String institusi = request.getParameter("institusi");
        String programStudi = request.getParameter("programStudi");
        String semesterStr = request.getParameter("semester");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (namaLengkap == null || namaLengkap.trim().isEmpty() ||
            nim == null || nim.trim().isEmpty() ||
            username == null || username.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Seluruh kolom wajib diisi.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "Konfirmasi kata sandi tidak cocok.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        if (password.length() < 6) {
            request.setAttribute("errorMessage", "Kata sandi minimal 6 karakter.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        String cleanUsername = username.trim().toLowerCase();
        String cleanNim = nim.trim();
        String cleanEmail = email.trim().toLowerCase();

        if (userDAO.isDuplicate(cleanUsername, cleanNim, cleanEmail)) {
            request.setAttribute("errorMessage", "Username, NIM, atau Email sudah terdaftar. Gunakan data lain.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        int semester = 5;
        try {
            semester = Integer.parseInt(semesterStr);
        } catch (NumberFormatException ignored) {}

        User newUser = new User(
            0,
            cleanNim,
            cleanUsername,
            namaLengkap.trim(),
            cleanEmail,
            (institusi != null && !institusi.trim().isEmpty()) ? institusi.trim() : "Telkom University Purwokerto",
            (programStudi != null && !programStudi.trim().isEmpty()) ? programStudi.trim() : "S1 Sains Data",
            semester,
            15000000L, // Kuota awal default Rp 15.000.000
            "MAHASISWA"
        );

        boolean success = userDAO.registerUser(newUser, password);
        if (success) {
            HttpSession session = request.getSession(true);
            session.setAttribute("registerSuccess", "Registrasi berhasil! Silakan masuk menggunakan username \"" + cleanUsername + "\".");
            response.sendRedirect(request.getContextPath() + "/login");
        } else {
            request.setAttribute("errorMessage", "Terjadi kesalahan saat menyimpan data akun.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}