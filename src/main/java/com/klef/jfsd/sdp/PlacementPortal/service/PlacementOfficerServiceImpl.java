package com.klef.jfsd.sdp.PlacementPortal.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.klef.jfsd.sdp.PlacementPortal.model.PlacementOfficer;
import com.klef.jfsd.sdp.PlacementPortal.repository.PlacementOfficerRepository;

@Service
public class PlacementOfficerServiceImpl implements PlacementOfficerService {

    @Autowired
    private PlacementOfficerRepository placementOfficerRepository;

    @Override
    public String poRegistration(PlacementOfficer po) {
        placementOfficerRepository.save(po);
        return "Placement Officer Registered Successfully";
    }

    @Override
    public PlacementOfficer checkPOLogin(String email, String password) {
        return placementOfficerRepository.checkOfficerLogin(email, password);
    }


	@Override
	public String updatepo(PlacementOfficer po) {
		PlacementOfficer plao = placementOfficerRepository.findById(po.getId()).get();
		plao.setName(po.getName());
		plao.setEmail(po.getEmail());
		plao.setPhone(po.getPhone());
		plao.setDepartment(po.getDepartment());
		plao.setPassword(po.getPassword());
		
		placementOfficerRepository.save(plao);
		
		return "Placement Officer Updated Successfully";
	}

	@Override
	public List<PlacementOfficer> viewpobyid(int id) {
		return placementOfficerRepository.viewpobyid(id);
	}

	@Override
	public PlacementOfficer findpoById(int id) {
		return placementOfficerRepository.findById(id).orElse(null);
	}
}
