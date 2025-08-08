package com.klef.jfsd.sdp.PlacementPortal.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.klef.jfsd.sdp.PlacementPortal.model.Admin;
import com.klef.jfsd.sdp.PlacementPortal.model.Employee;
import com.klef.jfsd.sdp.PlacementPortal.model.PlacementOfficer;
import com.klef.jfsd.sdp.PlacementPortal.model.Student;
import com.klef.jfsd.sdp.PlacementPortal.repository.AdminRepository;
import com.klef.jfsd.sdp.PlacementPortal.repository.EmployeeRepository;
import com.klef.jfsd.sdp.PlacementPortal.repository.PlacementOfficerRepository;
import com.klef.jfsd.sdp.PlacementPortal.repository.StudentRepository;


@Service
public class AdminServiceImpl implements AdminService
{

	@Autowired
	private EmployeeRepository employeeRepository;
	
	@Autowired
	private AdminRepository adminRepository;
	
	@Autowired
	private PlacementOfficerRepository officerRepository;
	
	@Autowired
	private StudentRepository studentRepository;

	@Override
	public List<Employee> ViewAllEmployees()
	{
		
		return employeeRepository.findAll();
	}

	@Override
	public Admin checkadminLogin(String uname, String pwd)
	{
		return adminRepository.checkadminLogin(uname, pwd);
	}

	@Override
	public String deleteemp(int eid)
	{
		employeeRepository.deleteById(eid);
		return "Deleted Successfully";
	}

	@Override
	public long empcount()
	{
		return employeeRepository.count();
	}

	@Override
	public List<PlacementOfficer> ViewAllOfficers() {
		return officerRepository.findAll();
	}

	@Override
	public String deletepo(int pid) {
		officerRepository.deletepobyid(pid);
		return "Officer Deleted";
		
	}

	@Override
	public List<Student> ViewAllStudents() {
		return studentRepository.findAll();
	}

	@Override
	public String deletestu(int sid) {
		studentRepository.deleteById(sid);
		return null;
	}
	
	
}
