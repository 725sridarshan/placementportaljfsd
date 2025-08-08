package com.klef.jfsd.sdp.PlacementPortal.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.klef.jfsd.sdp.PlacementPortal.model.Application;

@Repository
public interface ApplicationRepository extends JpaRepository<Application, Integer> 
{
	boolean existsByMailAndJobId(String mail, int jobId);
}
