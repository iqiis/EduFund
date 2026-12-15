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
    private static int demoUserIdSeq = 6;

    static {
        DEMO_USERS.add(new DemoUser("admin123",
                new User(0, "ADM-001", "admin", "Administrator EduFund", "admin@edufund.id",
                        "Telkom University Purwokerto", "Manajemen Pendanaan", 0, 0L, "ADMIN")));
        DEMO_USERS.add(new DemoUser("balqis123",
                new User(1, "103132430011", "balqis", "Balqis Awaluna Rahmah", "balqisawaluna@gmail.com",
                        "Telkom University Purwokerto", "S1 Sains Data", 5, 15000000L, "MAHASISWA")));
        DEMO_USERS.add(new DemoUser("isna123",
                new User(2, "103132430004", "isna", "Isna Farhah Umami", "isnaumami@gmail.com",
                        "Telkom University Purwokerto", "S1 Sains Data", 5, 15000000L, "MAHASISWA")));
        DEMO_USERS.add(new DemoUser("indy123",
                new User(3, "103132400006", "indy", "Anindya Sukma Dwiyanda", "anindya@gmail.com",
                        "Telkom University Purwokerto", "S1 Sains Data", 5, 15000000L, "MAHASISWA")));
        DEMO_USERS.add(new DemoUser("calya123",
                new User(4, "103132400020", "calya", "Calya Alesita Putri Irawan", "calyaalesita@gmail.com",
                        "Telkom University Purwokerto", "S1 Sains Data", 5, 15000000L, "MAHASISWA")));
        DEMO_USERS.add(new DemoUser("abid123",
                new User(5, "103132400025", "abid", "Andi Abid", "abid@gmail.com",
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

    public boolean isDuplicate(String username, String nim, String email) {
        String sql = "SELECT COUNT(*) FROM users WHERE username = ? OR nim = ? OR email = ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, username);
            stmt.setString(2, nim);
            stmt.setString(3, email);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
            return false;
        } catch (SQLException e) {
            for (DemoUser du : DEMO_USERS) {
                User u = du.user;
                if (u.getUsername().equalsIgnoreCase(username)
                        || u.getNim().equalsIgnoreCase(nim)
                        || u.getEmail().equalsIgnoreCase(email)) {
                    return true;
                }
            }
            return false;
        }
    }

    public boolean registerUser(User user, String password) {
        String sql = "INSERT INTO users (nim, username, nama_lengkap, email, password, institusi, program_studi, semester, plafon_maksimal, role) "
                +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'MAHASISWA')";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, user.getNim());
            stmt.setString(2, user.getUsername());
            stmt.setString(3, user.getNamaLengkap());
            stmt.setString(4, user.getEmail());
            stmt.setString(5, password);
            stmt.setString(6, user.getInstitusi());
            stmt.setString(7, user.getProgramStudi());
            stmt.setInt(8, user.getSemester());
            stmt.setLong(9, user.getPlafonMaksimal());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            user.setId(demoUserIdSeq++);
            user.setRole("MAHASISWA");
            DEMO_USERS.add(new DemoUser(password, user));
            return true;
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