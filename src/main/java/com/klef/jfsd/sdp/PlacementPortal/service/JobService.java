package com.klef.jfsd.sdp.PlacementPortal.service;

import java.util.List;

import com.klef.jfsd.sdp.PlacementPortal.model.Application;
import com.klef.jfsd.sdp.PlacementPortal.model.Job;

public interface JobService 
{
   public List<Job> viewAllJobs(); 
   public void saveApplication(Application application);
   public boolean checkApplicationExists(String email, int jobId);
}
