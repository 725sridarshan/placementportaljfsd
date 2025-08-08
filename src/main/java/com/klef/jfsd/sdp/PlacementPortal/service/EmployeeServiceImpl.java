package com.klef.jfsd.sdp.PlacementPortal.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.klef.jfsd.sdp.PlacementPortal.model.Employee;
import com.klef.jfsd.sdp.PlacementPortal.model.Job;
import com.klef.jfsd.sdp.PlacementPortal.repository.EmployeeRepository;
import com.klef.jfsd.sdp.PlacementPortal.repository.JobRepository;
import com.klef.jfsd.sdp.PlacementPortal.repository.ResumeRepository;


@Service
public class EmployeeServiceImpl implements EmployeeService
{
	@Autowired
	private EmployeeRepository employeeRepository;
	
	@Autowired
	 private JobRepository jobRepository;
	
	 @Autowired
	 private ResumeRepository resumeRepository;

	@Override
	public String EmployeeRegistration(Employee employee)
	{
		employeeRepository.save(employee);
		return "Employee Registered Successfully";
	}

	@Override
	public Employee checkempLogin(String email, String pwd)
	{
		return employeeRepository.checkempLogin(email, pwd);
	}

	@Override
	public String updateemp(Employee e)
	{
		Employee emp = employeeRepository.findById(e.getId()).get();
		emp.setContact(e.getContact());
		emp.setDateofbirth(e.getDateofbirth());
		emp.setDepartment(e.getDepartment());
		emp.setGender(e.getGender());
		emp.setLocation(e.getLocation());
		emp.setName(e.getName());
		emp.setPassword(e.getPassword());
		emp.setSalary(e.getSalary());
		
		employeeRepository.save(emp);
		
		return "Employee Updated Successfully";
	}
	
	@Override
	public List<Employee> viewempbyid(int id)
	{
		return employeeRepository.viewempbyid(id);
	}
	
	@Override
	public Employee findEmployeeById(int id) 
	{
	    return employeeRepository.findById(id).orElse(null);
	}

	@Override
	public String saveJob(Job job) 
	{
		 jobRepository.save(job);
        return "Job posted successfully!";
    }	
	


}
