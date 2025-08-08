package com.klef.jfsd.sdp.PlacementPortal.service;

import java.util.List;

import com.klef.jfsd.sdp.PlacementPortal.model.Employee;
import com.klef.jfsd.sdp.PlacementPortal.model.Job;

public interface EmployeeService 
{
	public String EmployeeRegistration(Employee employee);
	public Employee checkempLogin(String email, String pwd);
	public String  updateemp(Employee e);
	public List<Employee> viewempbyid(int id); 
	public Employee findEmployeeById(int id);
	public String saveJob(Job job);
}
