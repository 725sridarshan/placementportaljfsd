package com.klef.jfsd.sdp.PlacementPortal.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.klef.jfsd.sdp.PlacementPortal.model.Job;

@Repository
public interface JobRepository extends JpaRepository<Job, Integer> 
{  
}
