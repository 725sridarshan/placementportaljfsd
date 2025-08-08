package com.klef.jfsd.sdp.PlacementPortal.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;

import com.klef.jfsd.sdp.PlacementPortal.model.Resume;

@Controller
public class ResumeController {

    // ** Save Resume **
    @PostMapping("resume/add")
    public String saveResume(Resume resume, Model model) 
    {
          model.addAttribute("message", "Resume added successfully!");
        return "resume-success.jsp";
    }
}

