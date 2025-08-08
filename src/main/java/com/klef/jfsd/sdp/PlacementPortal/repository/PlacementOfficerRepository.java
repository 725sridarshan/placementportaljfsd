package com.klef.jfsd.sdp.PlacementPortal.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.klef.jfsd.sdp.PlacementPortal.model.PlacementOfficer;

import jakarta.transaction.Transactional;


@Repository
public interface PlacementOfficerRepository extends JpaRepository<PlacementOfficer, Integer> {
    
    @Query("select p from PlacementOfficer p where p.email = ?1 and p.password = ?2")
    public PlacementOfficer checkOfficerLogin(String email, String pwd);
    
	@Query("update PlacementOfficer p set p.name=?1 where p.id=?2 ")
	@Modifying // DML
	@Transactional // auto commit
	public int updateponame(String name, int id);
	
	@Query("delete from PlacementOfficer p where p.id = ?1")
	@Modifying // DML
	@Transactional // auto commit
	public int deletepobyid(int id);
	
	@Query("select p from PlacementOfficer p where p.id = ?1")
	public List<PlacementOfficer> viewpobyid(int id);
    
}
