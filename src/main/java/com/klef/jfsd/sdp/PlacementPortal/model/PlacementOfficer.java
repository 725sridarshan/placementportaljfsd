package com.klef.jfsd.sdp.PlacementPortal.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "po_table") // Change table name as needed
public class PlacementOfficer {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "officer_id")
    private int id;

    @Column(name = "officer_name", nullable = false, length = 50)
    private String name;

    @Column(name = "officer_email", nullable = false, unique = true, length = 50)
    private String email;

    @Column(name = "officer_phone", nullable = false, length = 20)
    private String phone;

    @Column(name = "officer_department", nullable = false, length = 50)
    private String department;

    @Column(name = "officer_password", nullable = false, length = 50)
    private String password;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
