package com.klef.jfsd.sdp.PlacementPortal.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.klef.jfsd.sdp.PlacementPortal.model.Resume;
import com.klef.jfsd.sdp.PlacementPortal.model.Student;
import com.klef.jfsd.sdp.PlacementPortal.repository.ResumeRepository;
import com.klef.jfsd.sdp.PlacementPortal.repository.StudentRepository;

@Service
public class StudentServiceimpl implements StudentService
{
	@Autowired
	private StudentRepository studentRepository;
	
	@Autowired
	private ResumeRepository resumeRepository;
	
	
	@Override
	public String StudentRegistration(Student student) 
	{
		studentRepository.save(student);
		return "Student Registered Successfully";
	}

	@Override
	public Student checkstdlogin(String email, String pwd)
	{
		return studentRepository.checkstdlogin(email, pwd);
	}

	@Override
	public List<Student> viewstudentbyid(int id)
	{
		return studentRepository.viewstudentbyid(id);
	}

	@Override
	public String updatestudent(Student s)
	{
		Student stu = studentRepository.findById(s.getId()).get();
		stu.setName(s.getName());
		stu.setGender(s.getGender());
		stu.setDateofbirth(s.getDateofbirth());
		stu.setDepartment(s.getDepartment());
		stu.setEmail(s.getEmail());
		stu.setPassword(s.getPassword());
		stu.setContact(s.getContact());
		
		studentRepository.save(stu);
		
		return "Student Updated Successfully";
	}

	@Override
	public Student findStudentById(int id)
	{
		return studentRepository.findById(id).orElse(null);
	}
	
	@Override
	public String addResume(Resume resume) {
		resumeRepository.save(resume);
		return "Resume added successfully";
	}

	@Override
	public String updateResume(Resume resume) {
		try {
			if (resumeRepository.existsById(resume.getId()))
			{
				resumeRepository.save(resume);
				return "Resume updated successfully!";
			} else 
			{
				return "Resume not found!";
			}
		} catch (Exception e) 
		{
			System.out.println("Error occurred while updating the resume: " + e.getMessage());
			return "An error occurred while updating the resume. Please try again.";
		}
	}

}