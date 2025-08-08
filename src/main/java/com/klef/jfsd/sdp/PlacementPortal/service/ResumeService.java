package com.klef.jfsd.sdp.PlacementPortal.service;


import com.klef.jfsd.sdp.PlacementPortal.model.Resume;

import java.util.List;

public interface ResumeService {
    Resume saveResume(Resume resume);
   public List<Resume> ViewAllResumes();
    boolean deleteResumeById(int id);
    public Resume getResumeById(int studentId);
}

