package com.klef.jfsd.sdp.PlacementPortal.repository;

import com.klef.jfsd.sdp.PlacementPortal.model.Resume;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ResumeRepository extends JpaRepository<Resume, Integer> {

	public Resume findById(int resumeId);
	
}
