package com.klef.jfsd.sdp.PlacementPortal.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "student_table")
public class Student
{
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  @Column(name = "std_id")
  private int id;
  @Column(name = "std_name",nullable = false,length = 50)
  private String name;
  @Column(name = "std_gender",nullable = false,length = 10)
  private String gender;
  @Column(name="std_dob",nullable=false,length = 20)
  private String dateofbirth;
  @Column(name = "std_department",nullable = false,length = 30)
  private String department;
  @Column(name = "std_email",nullable = false,length = 50,unique = true)
  private String email;
  @Column(name="std_password",nullable=false,length = 50)
  private String password;
  @Column(name = "std_contact",nullable = false,length = 20,unique = true)
  private String contact;
  @Column(name="std_status",nullable=false,length = 50)
  private String status;
  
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
public String getGender() {
	return gender;
}
public void setGender(String gender) {
	this.gender = gender;
}
public String getDateofbirth() {
	return dateofbirth;
}
public void setDateofbirth(String dateofbirth) {
	this.dateofbirth = dateofbirth;
}
public String getDepartment() {
	return department;
}
public void setDepartment(String department) {
	this.department = department;
}
public String getEmail() {
	return email;
}
public void setEmail(String email) {
	this.email = email;
}
public String getContact() {
	return contact;
}
public void setContact(String contact) {
	this.contact = contact;
}
public String getPassword() {
	return password;
}
public void setPassword(String password) {
	this.password = password;
}
public String getStatus() {
	return status;
}
public void setStatus(String status) {
	this.status = status;
}

}