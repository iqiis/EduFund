package com.edufund.model;

import com.edufund.exception.QuotaExceededException;
import java.sql.Date;

public class ProgramBeasiswa {
    private int idProgram;
    private String namaProgram;
    private String kategori;
    private double nominalDana;
    private int kuotaTotal;
    private int kuotaTersisa;
    private int minimalSemester;
    private double minimalIPK;
    private boolean statusAktif;
    private Date tanggalBuka;
    private Date tanggalTutup;

    public ProgramBeasiswa(int idProgram, String namaProgram, String kategori,
            double nominalDana, int kuotaTotal, int minimalSemester,
            double minimalIPK, Date tanggalBuka, Date tanggalTutup) {
        this.idProgram = idProgram;
        this.namaProgram = namaProgram;
        this.kategori = kategori;
        this.nominalDana = nominalDana;
        this.kuotaTotal = kuotaTotal;
        this.kuotaTersisa = kuotaTotal;
        this.minimalSemester = minimalSemester;
        this.minimalIPK = minimalIPK;
        this.statusAktif = true;
        this.tanggalBuka = tanggalBuka;
        this.tanggalTutup = tanggalTutup;
    }

    public void updateKuota(int jumlahTerpakai) throws QuotaExceededException {
        if (jumlahTerpakai < 0) {
            throw new IllegalArgumentException("jumlahTerpakai tidak boleh negatif");
        }
        if (jumlahTerpakai > this.kuotaTersisa) {
            throw new QuotaExceededException("Kuota program beasiswa tidak mencukupi");
        }
        this.kuotaTersisa -= jumlahTerpakai;
    }

    public void setStatus(boolean aktif) {
        this.statusAktif = aktif;
    }

    public boolean isEligible(int semesterMhs, double ipkMhs) {
        return this.statusAktif
                && semesterMhs >= this.minimalSemester
                && ipkMhs >= this.minimalIPK;
    }

    public int getSisaKuota() {
        return this.kuotaTersisa;
    }

    // Getter & Setter sesuai kebutuhan DAO/Servlet
    public int getIdProgram() {
        return idProgram;
    }

    public String getNamaProgram() {
        return namaProgram;
    }

    public String getKategori() {
        return kategori;
    }

    public double getNominalDana() {
        return nominalDana;
    }

    public int getKuotaTotal() {
        return kuotaTotal;
    }

    public int getMinimalSemester() {
        return minimalSemester;
    }

    public double getMinimalIPK() {
        return minimalIPK;
    }

    public boolean isStatusAktif() {
        return statusAktif;
    }

    public Date getTanggalBuka() {
        return tanggalBuka;
    }

    public Date getTanggalTutup() {
        return tanggalTutup;
    }
}