package com.edufund.model;

public class PengajuanDana {
    private int id;
    private String kodePengajuan;
    private String userNim;
    private String jenisPendanaan;
    private long nominal;
    private int tenorBulan;
    private String semesterTujuan;
    private String keterangan;
    private String evidence;
    private String status;
    private String tanggalPengajuan;

    public PengajuanDana() {
    }

    public PengajuanDana(int id, String kodePengajuan, String userNim, String jenisPendanaan,
            long nominal, int tenorBulan, String semesterTujuan,
            String keterangan, String evidence, String status, String tanggalPengajuan) {
        this.id = id;
        this.kodePengajuan = kodePengajuan;
        this.userNim = userNim;
        this.jenisPendanaan = jenisPendanaan;
        this.nominal = nominal;
        this.tenorBulan = tenorBulan;
        this.semesterTujuan = semesterTujuan;
        this.keterangan = keterangan;
        this.evidence = evidence;
        this.status = status;
        this.tanggalPengajuan = tanggalPengajuan;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getKodePengajuan() {
        return kodePengajuan;
    }

    public void setKodePengajuan(String kodePengajuan) {
        this.kodePengajuan = kodePengajuan;
    }

    public String getUserNim() {
        return userNim;
    }

    public void setUserNim(String userNim) {
        this.userNim = userNim;
    }

    public String getJenisPendanaan() {
        return jenisPendanaan;
    }

    public void setJenisPendanaan(String jenisPendanaan) {
        this.jenisPendanaan = jenisPendanaan;
    }

    public long getNominal() {
        return nominal;
    }

    public void setNominal(long nominal) {
        this.nominal = nominal;
    }

    public int getTenorBulan() {
        return tenorBulan;
    }

    public void setTenorBulan(int tenorBulan) {
        this.tenorBulan = tenorBulan;
    }

    public String getSemesterTujuan() {
        return semesterTujuan;
    }

    public void setSemesterTujuan(String semesterTujuan) {
        this.semesterTujuan = semesterTujuan;
    }

    public String getKeterangan() {
        return keterangan;
    }

    public void setKeterangan(String keterangan) {
        this.keterangan = keterangan;
    }

    public String getEvidence() {
        return evidence;
    }

    public void setEvidence(String evidence) {
        this.evidence = evidence;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getTanggalPengajuan() {
        return tanggalPengajuan;
    }

    public void setTanggalPengajuan(String tanggalPengajuan) {
        this.tanggalPengajuan = tanggalPengajuan;
    }
}