package com.edufund.model;

public class User {
    private int id;
    private String nim;
    private String username;
    private String namaLengkap;
    private String email;
    private String institusi;
    private String programStudi;
    private int semester;
    private long plafonMaksimal;
    private String role;

    public User() {}

    public User(int id, String nim, String username, String namaLengkap, String email, String institusi,
                String programStudi, int semester, long plafonMaksimal, String role) {
        this.id = id;
        this.nim = nim;
        this.username = username;
        this.namaLengkap = namaLengkap;
        this.email = email;
        this.institusi = institusi;
        this.programStudi = programStudi;
        this.semester = semester;
        this.plafonMaksimal = plafonMaksimal;
        this.role = role;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNim() { return nim; }
    public void setNim(String nim) { this.nim = nim; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getNamaLengkap() { return namaLengkap; }
    public void setNamaLengkap(String namaLengkap) { this.namaLengkap = namaLengkap; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getInstitusi() { return institusi; }
    public void setInstitusi(String institusi) { this.institusi = institusi; }

    public String getProgramStudi() { return programStudi; }
    public void setProgramStudi(String programStudi) { this.programStudi = programStudi; }

    public int getSemester() { return semester; }
    public void setSemester(int semester) { this.semester = semester; }

    public long getPlafonMaksimal() { return plafonMaksimal; }
    public void setPlafonMaksimal(long plafonMaksimal) { this.plafonMaksimal = plafonMaksimal; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
}
