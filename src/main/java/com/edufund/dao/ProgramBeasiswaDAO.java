package com.edufund.dao;

import com.edufund.config.DatabaseConnection;
import com.edufund.exception.DatabaseException;
import com.edufund.exception.QuotaExceededException;
import com.edufund.model.ProgramBeasiswa;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ProgramBeasiswaDAO {

    public List<ProgramBeasiswa> findAll() throws DatabaseException {
        String sql = "SELECT id_program, nama_program, kategori, nominal_dana, kuota_total, " +
                "kuota_tersisa, minimal_semester, minimal_ipk, status_aktif, tanggal_buka, tanggal_tutup " +
                "FROM program_beasiswa ORDER BY id_program DESC";
        List<ProgramBeasiswa> list = new ArrayList<>();

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapRow(rs));
            }
            return list;
        } catch (SQLException e) {
            throw new DatabaseException("Gagal mengambil daftar program beasiswa.", e);
        }
    }

    public ProgramBeasiswa findById(int idProgram) throws DatabaseException {
        String sql = "SELECT id_program, nama_program, kategori, nominal_dana, kuota_total, " +
                "kuota_tersisa, minimal_semester, minimal_ipk, status_aktif, tanggal_buka, tanggal_tutup " +
                "FROM program_beasiswa WHERE id_program = ?";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idProgram);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
                return null;
            }
        } catch (SQLException e) {
            throw new DatabaseException("Gagal mencari program beasiswa dengan ID " + idProgram, e);
        }
    }

    public int insert(ProgramBeasiswa program, String adminNim) throws DatabaseException {
        String sql = "INSERT INTO program_beasiswa " +
                "(nama_program, kategori, nominal_dana, kuota_total, kuota_tersisa, " +
                "minimal_semester, minimal_ipk, status_aktif, tanggal_buka, tanggal_tutup, created_by_nim) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, program.getNamaProgram());
            ps.setString(2, program.getKategori());
            ps.setDouble(3, program.getNominalDana());
            ps.setInt(4, program.getKuotaTotal());
            ps.setInt(5, program.getSisaKuota());
            ps.setInt(6, program.getMinimalSemester());
            ps.setDouble(7, program.getMinimalIPK());
            ps.setInt(8, program.isStatusAktif() ? 1 : 0);
            ps.setDate(9, program.getTanggalBuka());
            ps.setDate(10, program.getTanggalTutup());
            ps.setString(11, adminNim);

            int affected = ps.executeUpdate();
            if (affected == 0) {
                throw new DatabaseException("Gagal menyimpan program beasiswa baru.", null);
            }

            try (ResultSet keys = ps.getGeneratedKeys()) {
                return keys.next() ? keys.getInt(1) : affected;
            }
        } catch (SQLException e) {
            throw new DatabaseException("Error SQL saat menambahkan program beasiswa.", e);
        }
    }

    public boolean update(ProgramBeasiswa program) throws DatabaseException {
        String sql = "UPDATE program_beasiswa SET " +
                "nama_program = ?, kategori = ?, nominal_dana = ?, kuota_total = ?, " +
                "kuota_tersisa = ?, minimal_semester = ?, minimal_ipk = ?, " +
                "status_aktif = ?, tanggal_buka = ?, tanggal_tutup = ? " +
                "WHERE id_program = ?";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, program.getNamaProgram());
            ps.setString(2, program.getKategori());
            ps.setDouble(3, program.getNominalDana());
            ps.setInt(4, program.getKuotaTotal());
            ps.setInt(5, program.getSisaKuota());
            ps.setInt(6, program.getMinimalSemester());
            ps.setDouble(7, program.getMinimalIPK());
            ps.setInt(8, program.isStatusAktif() ? 1 : 0);
            ps.setDate(9, program.getTanggalBuka());
            ps.setDate(10, program.getTanggalTutup());
            ps.setInt(11, program.getIdProgram());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new DatabaseException("Error SQL saat memperbarui program beasiswa.", e);
        }
    }

    public boolean kurangiKuota(int idProgram, int jumlahTerpakai)
            throws DatabaseException, QuotaExceededException {
        if (jumlahTerpakai <= 0) {
            throw new IllegalArgumentException("jumlahTerpakai harus lebih dari 0.");
        }

        String selectSql = "SELECT kuota_tersisa FROM program_beasiswa WHERE id_program = ?";
        String updateSql = "UPDATE program_beasiswa SET kuota_tersisa = kuota_tersisa - ? " +
                "WHERE id_program = ? AND kuota_tersisa >= ?";

        try (Connection conn = DatabaseConnection.getConnection()) {
            conn.setAutoCommit(false);

            try (PreparedStatement checkPs = conn.prepareStatement(selectSql)) {
                checkPs.setInt(1, idProgram);
                try (ResultSet rs = checkPs.executeQuery()) {
                    if (!rs.next()) {
                        conn.rollback();
                        return false;
                    }
                    int sisa = rs.getInt("kuota_tersisa");
                    if (sisa < jumlahTerpakai) {
                        conn.rollback();
                        throw new QuotaExceededException("Kuota program beasiswa tidak mencukupi.");
                    }
                }
            }

            try (PreparedStatement updatePs = conn.prepareStatement(updateSql)) {
                updatePs.setInt(1, jumlahTerpakai);
                updatePs.setInt(2, idProgram);
                updatePs.setInt(3, jumlahTerpakai);
                int updated = updatePs.executeUpdate();
                conn.commit();
                return updated > 0;
            } catch (SQLException e) {
                conn.rollback();
                throw new DatabaseException("Gagal mengurangi kuota program beasiswa.", e);
            } finally {
                conn.setAutoCommit(true);
            }
        } catch (SQLException e) {
            throw new DatabaseException("Gagal transaksi koneksi database pada update kuota.", e);
        }
    }

    public boolean deleteById(int idProgram) throws DatabaseException {
        String sql = "DELETE FROM program_beasiswa WHERE id_program = ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idProgram);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new DatabaseException("Gagal menghapus program beasiswa.", e);
        }
    }

    private ProgramBeasiswa mapRow(ResultSet rs) throws SQLException {
        int idProgram = rs.getInt("id_program");
        String namaProgram = rs.getString("nama_program");
        String kategori = rs.getString("kategori");
        double nominalDana = rs.getDouble("nominal_dana");
        int kuotaTotal = rs.getInt("kuota_total");
        int kuotaTersisa = rs.getInt("kuota_tersisa");
        int minimalSemester = rs.getInt("minimal_semester");
        double minimalIPK = rs.getDouble("minimal_ipk");
        boolean statusAktif = rs.getInt("status_aktif") == 1;
        Date tanggalBuka = rs.getDate("tanggal_buka");
        Date tanggalTutup = rs.getDate("tanggal_tutup");

        ProgramBeasiswa program = new ProgramBeasiswa(
                idProgram,
                namaProgram,
                kategori,
                nominalDana,
                kuotaTotal,
                minimalSemester,
                minimalIPK,
                tanggalBuka,
                tanggalTutup);
        program.setStatus(statusAktif);
        int terpakai = Math.max(0, kuotaTotal - kuotaTersisa);
        if (terpakai > 0) {
            try {
                program.updateKuota(terpakai);
            } catch (QuotaExceededException ignored) {
                // Sinkronisasi nilai dari DB jika data awal tidak konsisten
            }
        }
        return program;
    }
}