package com.edufund.dao;

import com.edufund.config.DatabaseConnection;
import com.edufund.model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    private static final List<DemoUser> DEMO_USERS = new ArrayList<>();

    static {
        DEMO_USERS.add(new DemoUser("admin123",
                new User(0, "ADM-001", "admin", "Administrator EduFund", "admin@edufund.id",
                        "Telkom University Purwokerto", "Manajemen Pendanaan", 0, 0L, "ADMIN")));
        DEMO_USERS.add(new DemoUser("balqis123",
                new User(1, "103132430011", "balqis", "Balqis Awaluna Rahmah", "balqisawaluna@gmail.com",
                        "Telkom University Purwokerto", "S1 Sains Data", 5, 15000000L, "MAHASISWA")));
        DEMO_USERS.add(new DemoUser("isna123",
                new User(2, "103132430004", "isna", "Isna Farhah Umami", "isnaumami24@gmail.com",
                        "Telkom University Purwokerto", "S1 Sains Data", 5, 15000000L, "MAHASISWA")));
        DEMO_USERS.add(new DemoUser("indy123",
                new User(3, "103132400006", "indy", "Anindya Sukma Dwiyanda", "anindyasd@gmail.com",
                        "Telkom University Purwokerto", "S1 Sains Data", 5, 15000000L, "MAHASISWA")));
        DEMO_USERS.add(new DemoUser("calya123",
                new User(4, "103132400020", "calya", "Calya Alesita Putri Irawan", "calyaalesita@gmail.com",
                        "Telkom University Purwokerto", "S1 Sains Data", 5, 15000000L, "MAHASISWA")));
        DEMO_USERS.add(new DemoUser("abid123",
                new User(5, "103132400025", "abid", "Abid Pratama", "abidpratama@gmail.com",
                        "Telkom University Purwokerto", "S1 Sains Data", 5, 15000000L, "MAHASISWA")));
    }

    public User authenticate(String username, String password) {
        String sql = "SELECT id, nim, username, nama_lengkap, email, institusi, program_studi, semester, plafon_maksimal, role "
                +
                "FROM users WHERE username = ? AND password = ?";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, username);
            stmt.setString(2, password);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new User(
                            rs.getInt("id"),
                            rs.getString("nim"),
                            rs.getString("username"),
                            rs.getString("nama_lengkap"),
                            rs.getString("email"),
                            rs.getString("institusi"),
                            rs.getString("program_studi"),
                            rs.getInt("semester"),
                            rs.getLong("plafon_maksimal"),
                            rs.getString("role"));
                }
            }
            return null;
        } catch (SQLException e) {
            String key = username.trim().toLowerCase();
            for (DemoUser du : DEMO_USERS) {
                User u = du.user;
                if (u.getUsername().equalsIgnoreCase(key) && du.password.equals(password)) {
                    return u;
                }
            }
            return null;
        }
    }

    private static class DemoUser {
        final String password;
        final User user;

        DemoUser(String password, User user) {
            this.password = password;
            this.user = user;
        }
    }
}