package com.edufund.controller;

import com.edufund.dao.UserDAO;
import com.edufund.exception.ValidationException;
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
    private static final String FIXED_INSTITUTION = "Telkom University Purwokerto";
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
        String institusi = FIXED_INSTITUTION;
        String programStudi = request.getParameter("programStudi");
        String semesterStr = request.getParameter("semester");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        try {
            validateRegistrationInput(namaLengkap, nim, username, email, password, confirmPassword);
        } catch (ValidationException ex) {
            request.setAttribute("errorMessage", ex.getMessage());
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
        } catch (NumberFormatException ignored) {
        }

        User newUser = new User(
                0,
                cleanNim,
                cleanUsername,
                namaLengkap.trim(),
                cleanEmail,
                institusi,
                (programStudi != null && !programStudi.trim().isEmpty()) ? programStudi.trim() : "S1 Sains Data",
                semester,
                15000000L,
                "MAHASISWA");

        boolean success = userDAO.registerUser(newUser, password);
        if (success) {
            HttpSession session = request.getSession(true);
            session.setAttribute("registerSuccess",
                    "Registrasi berhasil! Silakan masuk menggunakan username \"" + cleanUsername + "\".");
            response.sendRedirect(request.getContextPath() + "/login");
        } else {
            request.setAttribute("errorMessage", "Terjadi kesalahan saat menyimpan data akun.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }

    private void validateRegistrationInput(
            String namaLengkap,
            String nim,
            String username,
            String email,
            String password,
            String confirmPassword) throws ValidationException {
        if (namaLengkap == null || namaLengkap.trim().isEmpty() ||
                nim == null || nim.trim().isEmpty() ||
                username == null || username.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            throw new ValidationException("form", "Seluruh kolom wajib diisi.");
        }

        if (!password.equals(confirmPassword)) {
            throw new ValidationException("confirmPassword", "Konfirmasi kata sandi tidak cocok.");
        }

        if (password.length() < 6) {
            throw new ValidationException("password", "Kata sandi minimal 6 karakter.");
        }
    }
}