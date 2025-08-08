package com.klef.jfsd.sdp.PlacementPortal.service;

import java.util.List;

import com.klef.jfsd.sdp.PlacementPortal.model.Resume;
import com.klef.jfsd.sdp.PlacementPortal.model.Student;

public interface StudentService
{
	public String StudentRegistration(Student student);
	public Student checkstdlogin(String email,String pwd);
	public List<Student> viewstudentbyid(int id);
	public String updatestudent(Student s);
	public Student findStudentById(int id);
    public String addResume(Resume resume);
    public String updateResume(Resume resume);
}