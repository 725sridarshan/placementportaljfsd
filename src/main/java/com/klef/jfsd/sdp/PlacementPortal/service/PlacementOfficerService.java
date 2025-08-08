package com.klef.jfsd.sdp.PlacementPortal.service;

import java.util.List;

import com.klef.jfsd.sdp.PlacementPortal.model.PlacementOfficer;

public interface PlacementOfficerService {

    String poRegistration(PlacementOfficer po);
    PlacementOfficer checkPOLogin(String email, String pwd);
	public String  updatepo(PlacementOfficer po);
	public List<PlacementOfficer> viewpobyid(int id); 
	public PlacementOfficer findpoById(int id);
}
