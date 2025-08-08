package com.klef.jfsd.sdp.PlacementPortal.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.klef.jfsd.sdp.PlacementPortal.model.Admin;
import com.klef.jfsd.sdp.PlacementPortal.model.Employee;
import com.klef.jfsd.sdp.PlacementPortal.model.PlacementOfficer;
import com.klef.jfsd.sdp.PlacementPortal.model.Student;
import com.klef.jfsd.sdp.PlacementPortal.service.AdminService;
import com.klef.jfsd.sdp.PlacementPortal.service.EmployeeService;
import com.klef.jfsd.sdp.PlacementPortal.service.PlacementOfficerService;
import com.klef.jfsd.sdp.PlacementPortal.service.StudentService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class AdminController
{
	@Autowired
	private AdminService adminService;
	
	@Autowired
	private PlacementOfficerService placementOfficerService;
	
	@Autowired
	private EmployeeService employeeService;
	
	@Autowired
	private StudentService studentService;
	

	
	  @GetMapping("adminhome")
	  public ModelAndView adminhome()
	  {
	     ModelAndView mv= new ModelAndView();
	     mv.setViewName("adminhome");
	     
	     long count = adminService.empcount();
	     mv.addObject("count", count);
	     
	     return mv;
	  }
	  
	  @GetMapping("adminlogin")
	  public ModelAndView adminlogin()
	  {
	     ModelAndView mv= new ModelAndView();
	     mv.setViewName("login");
	     return mv;
	  }
	
	
	
	 @GetMapping("viewallemps")
	 public ModelAndView viewallemps() 
	 {
		ModelAndView mv = new ModelAndView();
	    List<Employee> emplist = adminService.ViewAllEmployees();
	    mv.setViewName("viewallemps");
	    mv.addObject("emplist", emplist);
	    return mv;
	 }
	 
	 @GetMapping("viewallpo")
	 public ModelAndView viewallpo() 
	 {
		ModelAndView mv = new ModelAndView();
	    List<PlacementOfficer> polist = adminService.ViewAllOfficers();
	    mv.setViewName("viewallpo");
	    mv.addObject("polist", polist);
	    return mv;
	 }
	 
	 @GetMapping("viewallstuds")
	 public ModelAndView viewallstuds() 
	 {
		ModelAndView mv = new ModelAndView();
	    List<Student> stulist = adminService.ViewAllStudents();
	    mv.setViewName("viewallstuds");
	    mv.addObject("stulist", stulist);
	    return mv;
	 }
	
	 
	 
	 @PostMapping("checkadminlogin")
	 public ModelAndView checkadminlogin(HttpServletRequest request)
	 {
		 
		 ModelAndView mv = new ModelAndView();
		 
		 String auname = request.getParameter("auname");
		 String apwd = request.getParameter("apwd");
		 
		 Admin admin = adminService.checkadminLogin(auname, apwd);
		 
		 if(admin != null)
		 {
			 mv.setViewName("adminhome");
		     long count = adminService.empcount();
		     mv.addObject("count", count);
		 }
		 else
		 {
			 mv.setViewName("adminloginfail");
			 mv.addObject("message", "Login Failed");
		 }
		 return mv;
	 }
	 
	 
	
	 @GetMapping("deleteemp")
	 public ModelAndView deleteemp() 
	 {
		ModelAndView mv = new ModelAndView();
	    List<Employee> emplist = adminService.ViewAllEmployees();
	    mv.setViewName("deleteemp");
	    mv.addObject("emplist", emplist);
	    return mv;
	 }
	 
	 @GetMapping("delete")
	 public String delete(@RequestParam("id") int eid)
	 {
		 adminService.deleteemp(eid);
		 return "redirect:/deleteemp";
	 }
	 
	 @GetMapping("deletepo")
	 public ModelAndView deletepo() 
	 {
		ModelAndView mv = new ModelAndView();
	    List<PlacementOfficer> polist = adminService.ViewAllOfficers();
	    mv.setViewName("deletepo");
	    mv.addObject("polist", polist);
	    return mv;
	 }
	 
	 @GetMapping("deleteplao")
	 public String deleteplao(@RequestParam("id") int pid)
	 {
		 adminService.deleteemp(pid);
		 return "redirect:/deletepo";
	 }
	 
	 @GetMapping("deletestuds")
	 public ModelAndView deletestuds() 
	 {
		ModelAndView mv = new ModelAndView();
	    List<Student> slist = adminService.ViewAllStudents();
	    mv.setViewName("deletestuds");
	    mv.addObject("slist", slist);
	    return mv;
	 }
	 
	 @GetMapping("deletestu")
	 public String deletestu(@RequestParam("id") int sid)
	 {
		 adminService.deletestu(sid);
		 return "redirect:/deletestuds";
	 }
	 
	 
	
	  @GetMapping("adminlogout")
	  public ModelAndView adminlogout(HttpServletRequest request)
	  {
		  HttpSession session = request.getSession();
		  
		  session.removeAttribute("admin");
	     ModelAndView mv= new ModelAndView();
	     mv.setViewName("login");
	     return mv;
	  }

	  @PostMapping("checklogin")
	  public ModelAndView checklogin(HttpServletRequest request)
	  {
		  ModelAndView mv = new ModelAndView();
			 
		  String email = request.getParameter("email");
		  String pwd = request.getParameter("pwd");
			 
		  Admin admin = adminService.checkadminLogin(email, pwd);
		  
		  Employee emp = employeeService.checkempLogin(email, pwd);
		  
		  PlacementOfficer po = placementOfficerService.checkPOLogin(email, pwd);
		  
		  Student student = studentService.checkstdlogin(email, pwd);
			 
		  if(admin != null)
		  {
			  HttpSession session =request.getSession();
			  session.setAttribute("admin",admin);
			  mv.setViewName("adminhome");
		  }
		  else if(emp != null)
		  {
			  HttpSession session = request.getSession();
			  session.setAttribute("employee", emp);
			  mv.setViewName("emphome");
		  }
		  else if(student != null)
		  {
			    HttpSession session =request.getSession();
			    session.setAttribute("student",student);
			    mv.setViewName("studenthome");
		  }
		  else if(po != null)
		  {
	            HttpSession session = request.getSession();
	            session.setAttribute("placementOfficer", po);
	            mv.setViewName("pohome");
		  }
		  else
		  {
			     mv.setViewName("login");
			     mv.addObject("message","Login Failed");
		  }
		  return mv;
	  }
	  
	  @GetMapping("login")
	  public ModelAndView login()
	  {
	     ModelAndView mv= new ModelAndView();
	     mv.setViewName("login");
	     return mv;
	  }
	  
	  @GetMapping("adminsessionfail")
	  public ModelAndView adminsessionfail()
	  {
	     ModelAndView mv= new ModelAndView();
	     mv.setViewName("adminsessionfail");
	     return mv;
	  }
	  
	  @GetMapping("contactus")
	  public ModelAndView contactus()
	  {
	     ModelAndView mv= new ModelAndView();
	     mv.setViewName("contactus");
	     return mv;
	  }
	  
	  @GetMapping("aboutus")
	  public ModelAndView aboutus()
	  {
	     ModelAndView mv= new ModelAndView();
	     mv.setViewName("aboutus");
	     return mv;
	  }

}
