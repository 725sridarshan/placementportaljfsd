package com.klef.jfsd.sdp.PlacementPortal.service;

import java.util.List;

import com.klef.jfsd.sdp.PlacementPortal.model.Admin;
import com.klef.jfsd.sdp.PlacementPortal.model.Employee;
import com.klef.jfsd.sdp.PlacementPortal.model.PlacementOfficer;
import com.klef.jfsd.sdp.PlacementPortal.model.Student;


public interface AdminService
{
	public List<Employee> ViewAllEmployees();
	public List<PlacementOfficer> ViewAllOfficers();
	public List<Student> ViewAllStudents();
	public Admin checkadminLogin(String uname, String pwd);
	public String deleteemp(int eid);
	public String deletepo(int pid);
	public String deletestu(int sid);
	public long empcount();
}
