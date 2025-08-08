package com.klef.jfsd.sdp.PlacementPortal.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

import com.klef.jfsd.sdp.PlacementPortal.model.Application;
import com.klef.jfsd.sdp.PlacementPortal.model.Job;
import com.klef.jfsd.sdp.PlacementPortal.repository.ApplicationRepository;
import com.klef.jfsd.sdp.PlacementPortal.repository.JobRepository;

@Service
public class JobServiceImpl implements JobService {
  
    @Autowired
    private JobRepository jobRepository;
    @Autowired
    private ApplicationRepository applicationRepository;

    @Override
    public List<Job> viewAllJobs()
    {
        return jobRepository.findAll(); 
    }

    public void saveApplication(Application application)
    {
        applicationRepository.save(application);
    }   
    public boolean checkApplicationExists(String email, int jobId) {
        return applicationRepository.existsByMailAndJobId(email, jobId);
    }

}
