package com.klef.jfsd.sdp.PlacementPortal.controller;



import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.klef.jfsd.sdp.PlacementPortal.model.Admin;
import com.klef.jfsd.sdp.PlacementPortal.model.Employee;
import com.klef.jfsd.sdp.PlacementPortal.model.Job;
import com.klef.jfsd.sdp.PlacementPortal.model.Resume;
import com.klef.jfsd.sdp.PlacementPortal.service.EmployeeService;
import com.klef.jfsd.sdp.PlacementPortal.service.JobService;
import com.klef.jfsd.sdp.PlacementPortal.service.ResumeService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class EmployeeController 
{
  @Autowired
  private EmployeeService employeeService;
	@Autowired
	private JobService jobService;
	@Autowired
	private ResumeService resumeService;
  
  @GetMapping("/")
 public ModelAndView home()
 {
    ModelAndView mv= new ModelAndView();
    mv.setViewName("home");
    return mv;
 }
  @GetMapping("empreg")
 public ModelAndView empreg()
 {
    ModelAndView mv= new ModelAndView();
    mv.setViewName("empreg");
    return mv;
 }
  @GetMapping("addpost")
 public ModelAndView addpost()
 {
    ModelAndView mv= new ModelAndView();
    mv.setViewName("addpost");
    return mv;
 }
  @PostMapping("insertemp")
  public ModelAndView insertemp(HttpServletRequest request)
  {
     String name = request.getParameter("ename");
   String gender = request.getParameter("egender");
   String dob = request.getParameter("edob");
   String dept = request.getParameter("edept");
   double salary = Double.parseDouble(request.getParameter("esalary"));
   String location = request.getParameter("elocation");
   String email = request.getParameter("eemail");
   String password = request.getParameter("epwd");
   String contact = request.getParameter("econtact");
   String status = "Registered";
   
     Employee emp = new Employee();
     emp.setName(name);
     emp.setGender(gender);
     emp.setDepartment(dept);
     emp.setDateofbirth(dob);
     emp.setSalary(salary);
     emp.setLocation(location);
     emp.setEmail(email);
     emp.setPassword(password);
     emp.setContact(contact);
     emp.setStatus(status);
     
     String msg = employeeService.EmployeeRegistration(emp);
     
     ModelAndView mv = new ModelAndView("regsuccess");
     mv.addObject("message", msg);
   
     return mv;

  }
  

  
  @GetMapping("emplogin")
 public ModelAndView emploign()
 {
    ModelAndView mv= new ModelAndView();
    mv.setViewName("login");
    return mv;
 }
  
  @GetMapping("emphome")
 public ModelAndView emphome()
 {
    ModelAndView mv= new ModelAndView();
    mv.setViewName("emphome");
    return mv;
 }
  
  
  @GetMapping("emplogout")
 public ModelAndView emplogout(HttpServletRequest request)
 {
	  HttpSession session = request.getSession();
	  
	  session.removeAttribute("employee");
	  
    ModelAndView mv= new ModelAndView();
    mv.setViewName("login");
    return mv;
 }
  
  
  @PostMapping("checkemplogin")
	 public ModelAndView checkemplogin(HttpServletRequest request)
	 {
		 
		 ModelAndView mv = new ModelAndView();
		 
		 String eemail = request.getParameter("eemail");
		 String pwd = request.getParameter("epwd");
		 
		 Employee emp = employeeService.checkempLogin(eemail, pwd);
		 
		 if(emp != null)
		 {
			 HttpSession session = request.getSession();
			 session.setAttribute("employee", emp);
			 // Employee is session variable
			 mv.setViewName("emphome");
			 
		 }
		 else
		 {
			 mv.setViewName("emploginfail");
			 mv.addObject("message", "Login Failed");
		 }
		 return mv;
	 }
  	
  @GetMapping("empsessionfail")
 public ModelAndView empsessionfail()
 {
    ModelAndView mv= new ModelAndView();
    mv.setViewName("empsessionfail");
    return mv;
 }
  
  @GetMapping("empprofile")
 public ModelAndView empprofile()
 {
    ModelAndView mv= new ModelAndView();
    mv.setViewName("empprofile");
    return mv;
 }
  
  @GetMapping("updateemp")
 public ModelAndView updateemp()
 {
    ModelAndView mv= new ModelAndView();
    mv.setViewName("updateemp");
    return mv;
 }
  
  @PostMapping("update")
  public ModelAndView update(HttpServletRequest request)
  {
     int id =Integer.parseInt(request.getParameter("eid"));
     String name = request.getParameter("ename");
   String gender = request.getParameter("egender");
   String dob = request.getParameter("edob");
   String dept = request.getParameter("edept");
   double salary = Double.parseDouble(request.getParameter("esalary"));
   String location = request.getParameter("elocation");
   String password = request.getParameter("epwd");
   String contact = request.getParameter("econtact");


     Employee emp = new Employee();
     emp.setId(id);
     emp.setName(name);
     emp.setGender(gender);
     emp.setDepartment(dept);
     emp.setDateofbirth(dob);
     emp.setSalary(salary);
     emp.setLocation(location);
     emp.setPassword(password);
     emp.setContact(contact);
     
     String msg = employeeService.updateemp(emp);
     
     ModelAndView mv = new ModelAndView("empsessionexpiry");
     mv.addObject("message", msg);
   
     return mv;

  }
  @GetMapping("viewempbyid")
  public ModelAndView viewempbyid(HttpServletRequest request) {
      ModelAndView mv = new ModelAndView("viewempbyid");
      
      HttpSession session = request.getSession();
      Admin sessionEmployee = (Admin) session.getAttribute("admin");
      
      if (sessionEmployee == null) {
          mv.setViewName("adminsessionfail");
          return mv;
      }

      mv.addObject("sessionEmployee", sessionEmployee); 
      return mv;
  }

  @PostMapping("viewempbyid")
  public ModelAndView viewEmployeeById(@RequestParam("id") int id, HttpServletRequest request) {
      ModelAndView mv = new ModelAndView("viewempbyid");

      HttpSession session = request.getSession();
      Admin sessionAdmin = (Admin) session.getAttribute("admin");

      if (sessionAdmin == null) {
          mv.setViewName("adminsessionfail");
          return mv;
      }

      Employee employee = employeeService.findEmployeeById(id); 

      if (employee != null) {
          mv.addObject("employee", employee);
      } else {
          mv.addObject("error", "No employee found with ID: " + id);
      }

      return mv;
  }
	@GetMapping("postjob")
	public ModelAndView postJob() {
		ModelAndView mv = new ModelAndView();
		mv.setViewName("postjob");
		return mv;
	}

	@PostMapping("savejob")
	public ModelAndView saveJob(HttpServletRequest request) {
		String title = request.getParameter("title");
		String description = request.getParameter("description");
		String location = request.getParameter("location");
		double salary = Double.parseDouble(request.getParameter("salary"));
		String requirements = request.getParameter("requirements");

		Job job = new Job();
		job.setTitle(title);
		job.setDescription(description);
		job.setLocation(location);
		job.setSalary(salary);
		job.setRequirements(requirements);

		String msg = employeeService.saveJob(job);

		ModelAndView mv = new ModelAndView("jobpostsuccess");
		mv.addObject("message", msg);

		return mv;
	}
	
	@GetMapping("viewalljobs")
	  public ModelAndView viewalljobs() {
	    List<Job> jobs = jobService.viewAllJobs();
	    ModelAndView mv = new ModelAndView("viewalljobs");
	    mv.addObject("jobs", jobs);
	    return mv;
	  }
	
	
	@GetMapping("viewallresumes")
	public ModelAndView viewAllResumes() {
		List<Resume> resumes = resumeService.ViewAllResumes();
		ModelAndView mv = new ModelAndView("viewallresumes"); // The JSP or view page where resumes will be displayed
		mv.addObject("resumes", resumes); // Add the list of resumes to the model
		return mv;
	}
	
	@GetMapping("viewresume")
	public ResponseEntity<byte[]> viewResume(@RequestParam("id") int id) throws Exception {
		Resume resume = resumeService.getResumeById(id);
		
			byte[] imageBytes = resume.getProfilePicture().getBytes(1, (int) resume.getProfilePicture().length());
			return ResponseEntity.ok().contentType(MediaType.APPLICATION_PDF) .body(imageBytes);
	
		
	}
	
  
}