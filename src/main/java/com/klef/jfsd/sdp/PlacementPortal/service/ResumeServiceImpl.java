package com.klef.jfsd.sdp.PlacementPortal.service;

import com.klef.jfsd.sdp.PlacementPortal.model.Resume;
import com.klef.jfsd.sdp.PlacementPortal.repository.ResumeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ResumeServiceImpl implements ResumeService {

	@Autowired
	private ResumeRepository resumeRepository;

	public Resume saveResume(Resume resume) {
		return resumeRepository.save(resume);
	}

	public Resume getResumeById(int id) {
		return resumeRepository.findById(id);
	}

	public void deleteResume(int id) {
		resumeRepository.deleteById(id);
	}

	@Override
	public List<Resume> ViewAllResumes() {
		return resumeRepository.findAll();
	}

	@Override
	public boolean deleteResumeById(int id) {
		// TODO Auto-generated method stub
		return false;
	}
}
