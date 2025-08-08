package com.klef.jfsd.sdp.PlacementPortal.controller;

import com.klef.jfsd.sdp.PlacementPortal.model.Admin;
import com.klef.jfsd.sdp.PlacementPortal.model.Application;
import com.klef.jfsd.sdp.PlacementPortal.model.Job;
import com.klef.jfsd.sdp.PlacementPortal.model.Resume;
import com.klef.jfsd.sdp.PlacementPortal.model.Student;
import com.klef.jfsd.sdp.PlacementPortal.service.JobService;
import com.klef.jfsd.sdp.PlacementPortal.service.ResumeService;
import com.klef.jfsd.sdp.PlacementPortal.service.StudentService;

import java.io.IOException;
import java.sql.Blob;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;

import javax.sql.rowset.serial.SerialException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class StudentController
{
@Autowired
 private StudentService studentservice;

@Autowired
private ResumeService resumeService;

@Autowired
private JobService jobService;


@GetMapping("studentreg")
public ModelAndView studentreg() 
{
  ModelAndView mv = new ModelAndView();
  mv.setViewName("studentreg");
  return mv;
}

@GetMapping("studentlogin")
public ModelAndView studentlogin() 
{
  ModelAndView mv = new ModelAndView();
  mv.setViewName("studentlogin");
  return mv;
}


@PostMapping("insertstd")
public ModelAndView insertstd(HttpServletRequest request) {
  String name = request.getParameter("sname");
  String gender = request.getParameter("sgender");
  String dob = request.getParameter("sdob");
  String dept = request.getParameter("sdept");
  String email = request.getParameter("semail");
  String password = request.getParameter("spwd");
  String contact = request.getParameter("scontact");
  String status = "Registered";

  Student std = new Student();
  std.setName(name);
  std.setGender(gender);
  std.setDateofbirth(dob);
  std.setDepartment(dept);
  std.setEmail(email);
  std.setPassword(password);
  std.setContact(contact);
  std.setStatus(status);

  String msg = studentservice.StudentRegistration(std);

  ModelAndView mv = new ModelAndView("regsuccess");
  mv.addObject("message", msg);

  return mv;
}
@PostMapping("checkstdlogin")
public ModelAndView checkstdlogin(HttpServletRequest request)
{
  ModelAndView mv = new ModelAndView();
  String eemail = request.getParameter("semail");
  String pwd = request.getParameter("spwd");
  
  Student student = studentservice.checkstdlogin(eemail, pwd);
  
  if(student!=null) 
  {
    HttpSession session =request.getSession();
    session.setAttribute("student",student);
    // employee is session variable
    
    mv.setViewName("studenthome");
  }
  else
  {
     mv.setViewName("login");
     mv.addObject("message","Login Failed");
  }
  return mv;
}

@GetMapping("studenthome")
public ModelAndView studenthome() 
{
  ModelAndView mv = new ModelAndView();
  mv.setViewName("studenthome");
  return mv;
}

@GetMapping("studentsessionfail")
public ModelAndView studentsessionfail() 
{    
  ModelAndView mv = new ModelAndView();
  mv.setViewName("studentsessionfail");
  return mv;
}
@GetMapping("studentlogout")
public ModelAndView studentlogout(HttpServletRequest request)
{
	  HttpSession session = request.getSession();
	  
	  session.removeAttribute("student");
	  
  ModelAndView mv= new ModelAndView();
  mv.setViewName("login");
  return mv;
}

@GetMapping("studentprofile")
public ModelAndView studentprofile()
{
   ModelAndView mv= new ModelAndView();
   mv.setViewName("studentprofile");
   return mv;
}




@GetMapping("updatestd")
public ModelAndView updatestd() {
  ModelAndView mv = new ModelAndView();
  mv.setViewName("updatestd");
  return mv;
}

@PostMapping("updatestudent")
public ModelAndView updatestudent(HttpServletRequest request)
{
  int id = Integer.parseInt(request.getParameter("sid"));
  String name = request.getParameter("sname");
  String gender = request.getParameter("sgender");
  String dob = request.getParameter("sdob");
  String dept = request.getParameter("sdept");
  String email = request.getParameter("semail");
  String password = request.getParameter("spwd");
  String contact = request.getParameter("scontact");

  Student std = new Student();
  std.setId(id);
  std.setName(name);
  std.setGender(gender);
  std.setDateofbirth(dob);
  std.setDepartment(dept);
  std.setEmail(email);
  std.setPassword(password);
  std.setContact(contact);

  String msg = studentservice.updatestudent(std);

  ModelAndView mv = new ModelAndView("studentsuccess");
  mv.addObject("message", msg);
  return mv;
}

@GetMapping("viewstudentbyid")
public ModelAndView viewstudentbyid(HttpServletRequest request) {
    ModelAndView mv = new ModelAndView("viewstudentbyid");
    
    HttpSession session = request.getSession();
    Admin sessionStudent = (Admin) session.getAttribute("admin");
    
    if (sessionStudent == null) {
        mv.setViewName("adminsessionfail");
        return mv;
    }

    mv.addObject("sessionStudent", sessionStudent); 
    return mv;
}

@PostMapping("viewstudentbyid")
public ModelAndView viewstudentbyid(@RequestParam("id") int id, HttpServletRequest request) {
    ModelAndView mv = new ModelAndView("viewstudentbyid");

    HttpSession session = request.getSession();
    Admin sessionAdmin = (Admin) session.getAttribute("admin");

    if (sessionAdmin == null) {
        mv.setViewName("adminsessionfail");
        return mv;
    }


    Student student = studentservice.findStudentById(id);

    if (student != null) {
        mv.addObject("student", student);
    } else {
        mv.addObject("error", "No Student found with ID: " + id);
    }

    return mv;
}

@GetMapping("addresume")
public ModelAndView showAddResumeForm() {
    ModelAndView mv = new ModelAndView();
    mv.setViewName("addresume");  // This JSP form is for adding a resume
    return mv;
}

@PostMapping("resumeadded")
public ModelAndView addResume(HttpServletRequest request, @RequestParam("profilePicture") MultipartFile file) throws Exception {
    ModelAndView mv = new ModelAndView();
    String msg = null;
    
    try {
    	String name = request.getParameter("name");
    	String email = request.getParameter("email");
    	String phone = request.getParameter("phone");
        String education = request.getParameter("education");
        String skills = request.getParameter("skills");
        String projects = request.getParameter("projects");
        String achievements = request.getParameter("achievements");

        // Convert MultipartFile to Blob
        byte[] bytes = file.getBytes();
        Blob profilePictureBlob = new javax.sql.rowset.serial.SerialBlob(bytes);

        // Create and populate Resume object
        Resume resume = new Resume();
        resume.setName(name);
        resume.setEmail(email);
        resume.setPhone(phone);
        resume.setEducation(education);
        resume.setSkills(skills);
        resume.setProjects(projects);
        resume.setAchievements(achievements);
        resume.setProfilePicture(profilePictureBlob);

        // Call service to save the resume
        msg = studentservice.addResume(resume);

        mv.setViewName("resumesuccess");
        mv.addObject("message", msg);
    } 
    catch (Exception e) {
        msg = e.getMessage();
        mv.setViewName("resume-error");
        mv.addObject("message", msg);
    }
    return mv;
}

@GetMapping("displayprofilepicture")
public ResponseEntity<byte[]> displayProfilePicture(@RequestParam("id") int studentId) throws Exception {
    Resume resume = resumeService.getResumeById(studentId);
    byte[] imageBytes = resume.getProfilePicture().getBytes(1, (int) resume.getProfilePicture().length());

    return ResponseEntity.ok().contentType(MediaType.IMAGE_JPEG).body(imageBytes);
}

@GetMapping("updateresume")
public ModelAndView updateResume() {
    ModelAndView mv = new ModelAndView();
    mv.setViewName("updateresume");
    return mv;
}


@PostMapping("updatedResume")
public ModelAndView updateResume(HttpServletRequest request, @RequestParam("profilePicture") MultipartFile file) throws IOException, SerialException, SQLException {
    // Extracting the parameters from the request
    int id = Integer.parseInt(request.getParameter("id"));
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String education = request.getParameter("education");
    String skills = request.getParameter("skills");
    String projects = request.getParameter("projects");
    String achievements = request.getParameter("achievements");

    // Getting the profile picture file from the request
    byte[] bytes = file.getBytes();
    Blob profilePictureBlob = new javax.sql.rowset.serial.SerialBlob(bytes);
    
    Resume resume = new Resume();
    resume.setId(id); 
    resume.setName(name);
    resume.setEmail(email);
    resume.setPhone(phone);
    resume.setEducation(education);
    resume.setSkills(skills);
    resume.setProjects(projects);
    resume.setAchievements(achievements);
    if (profilePictureBlob != null) {
        resume.setProfilePicture(profilePictureBlob);
    }

    String msg = null;
    try {
        msg = studentservice.updateResume(resume);
    } catch (Exception e) {
        msg = e.getMessage();
    }

    ModelAndView mv = new ModelAndView("resumesuccess");
    mv.addObject("message", msg);

    return mv;
}

@GetMapping("applyforjob")
public ModelAndView showApplicationForm(@RequestParam(required = false) Integer jobId, HttpSession session) {
    ModelAndView mv = new ModelAndView();

    // Check if the user is logged in
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        mv.setViewName("studentsessionfail");
        return mv;
    }

    if (jobId == null) {
        mv.setViewName("error");
        mv.addObject("message", "Job ID is missing!");
        return mv;
    }

    List<Job> jobs = jobService.viewAllJobs(); 
    Job selectedJob = null;

    for (Job job : jobs) {
        if (job.getId() == jobId) {
            selectedJob = job;
            break;
        }
    }

    if (selectedJob == null) {
        mv.setViewName("error");
        mv.addObject("message", "Job not found!");
        return mv;
    }

    mv.setViewName("applyforjob"); 
    mv.addObject("job", selectedJob); 
    mv.addObject("studentEmail", student.getEmail()); 
    return mv;
}

@PostMapping("applyforjob")
public ModelAndView handleApplicationSubmission(
        @RequestParam(value = "jobId", required = true) int jobId,
        @RequestParam(value = "email", required = true) String email) {
    ModelAndView mv = new ModelAndView();

    // Validate parameters
    if (email == null || email.isEmpty()) {
        mv.setViewName("error");
        mv.addObject("message", "Email is required to apply for the job.");
        return mv;
    }

    // Fetch job details
    List<Job> jobs = jobService.viewAllJobs();
    Job selectedJob = jobs.stream().filter(job -> job.getId() == jobId).findFirst().orElse(null);

    if (selectedJob == null) {
        mv.setViewName("error");
        mv.addObject("message", "Job not found!");
        return mv;
    }

    // Check if the application exists
    boolean applicationExists = jobService.checkApplicationExists(email, jobId);
    if (applicationExists) {
        mv.setViewName("error");
        mv.addObject("message", "You have already applied for this job!");
        return mv;
    }

    // Create application
    Application application = new Application();
    application.setJob(selectedJob);
    application.setMail(email);
    application.setApplicationDate(LocalDateTime.now());

    try {
        jobService.saveApplication(application);
        mv.setViewName("applicationsuccess");
        mv.addObject("message", "Application submitted successfully for the job: " + selectedJob.getTitle());
    } catch (Exception e) {
        mv.setViewName("error");
        mv.addObject("message", "Failed to submit application: " + e.getMessage());
    }

    return mv;
}


}

