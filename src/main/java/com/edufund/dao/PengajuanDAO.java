package com.edufund.dao;

import com.edufund.config.DatabaseConnection;
import com.edufund.model.PengajuanDana;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class PengajuanDAO {

    private static final List<PengajuanDana> DEMO_LIST = new ArrayList<>();
    private static int demoIdSeq = 1;

    public List<PengajuanDana> getByUserNim(String nim) {
        List<PengajuanDana> list = new ArrayList<>();
        String sql = "SELECT id, kode_pengajuan, user_nim, jenis_pendanaan, nominal, tenor_bulan, " +
                "semester_tujuan, keterangan, evidence, status, DATE_FORMAT(tanggal_pengajuan, '%Y-%m-%d') AS tgl " +
                "FROM pengajuan_dana WHERE user_nim = ? ORDER BY id DESC";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, nim);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    list.add(new PengajuanDana(
                            rs.getInt("id"),
                            rs.getString("kode_pengajuan"),
                            rs.getString("user_nim"),
                            rs.getString("jenis_pendanaan"),
                            rs.getLong("nominal"),
                            rs.getInt("tenor_bulan"),
                            rs.getString("semester_tujuan"),
                            rs.getString("keterangan"),
                            rs.getString("evidence"),
                            rs.getString("status"),
                            rs.getString("tgl")));
                }
            }
            return list;
        } catch (SQLException e) {
            List<PengajuanDana> fallback = new ArrayList<>();
            for (PengajuanDana p : DEMO_LIST) {
                if (p.getUserNim().equals(nim)) {
                    fallback.add(p);
                }
            }
            return fallback;
        }
    }

    public List<PengajuanDana> getAllPengajuan() {
        List<PengajuanDana> list = new ArrayList<>();
        String sql = "SELECT id, kode_pengajuan, user_nim, jenis_pendanaan, nominal, tenor_bulan, " +
                "semester_tujuan, keterangan, evidence, status, DATE_FORMAT(tanggal_pengajuan, '%Y-%m-%d') AS tgl " +
                "FROM pengajuan_dana ORDER BY id DESC";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                list.add(new PengajuanDana(
                        rs.getInt("id"),
                        rs.getString("kode_pengajuan"),
                        rs.getString("user_nim"),
                        rs.getString("jenis_pendanaan"),
                        rs.getLong("nominal"),
                        rs.getInt("tenor_bulan"),
                        rs.getString("semester_tujuan"),
                        rs.getString("keterangan"),
                        rs.getString("evidence"),
                        rs.getString("status"),
                        rs.getString("tgl")));
            }
            return list;
        } catch (SQLException e) {
            return new ArrayList<>(DEMO_LIST);
        }
    }

    public boolean tambahPengajuan(PengajuanDana p) {
        String kode = "EDF-2026-" + String.format("%03d", (int) (Math.random() * 900 + 100));
        String tgl = LocalDate.now().toString();
        String sql = "INSERT INTO pengajuan_dana (kode_pengajuan, user_nim, jenis_pendanaan, nominal, tenor_bulan, semester_tujuan, keterangan, evidence, status, tanggal_pengajuan) "
                +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'MENUNGGU VERIFIKASI', ?)";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, kode);
            stmt.setString(2, p.getUserNim());
            stmt.setString(3, p.getJenisPendanaan());
            stmt.setLong(4, p.getNominal());
            stmt.setInt(5, p.getTenorBulan());
            stmt.setString(6, p.getSemesterTujuan());
            stmt.setString(7, p.getKeterangan());
            stmt.setString(8, p.getEvidence());
            stmt.setString(9, tgl);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            p.setId(demoIdSeq++);
            p.setKodePengajuan(kode);
            p.setStatus("MENUNGGU VERIFIKASI");
            p.setTanggalPengajuan(tgl);
            DEMO_LIST.add(0, p);
            return true;
        }
    }

    public boolean updateStatus(int id, String statusBaru) {
        String sql = "UPDATE pengajuan_dana SET status = ? WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, statusBaru);
            stmt.setInt(2, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            for (PengajuanDana item : DEMO_LIST) {
                if (item.getId() == id) {
                    item.setStatus(statusBaru);
                    return true;
                }
            }
            return false;
        }
    }

    public boolean hapusPengajuan(int id, String nim) {
        String sql = "DELETE FROM pengajuan_dana WHERE id = ? AND user_nim = ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.setString(2, nim);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            return DEMO_LIST.removeIf(item -> item.getId() == id && item.getUserNim().equals(nim));
        }
    }
}