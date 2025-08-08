package com.klef.jfsd.sdp.PlacementPortal.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;

import com.klef.jfsd.sdp.PlacementPortal.model.Student;

import jakarta.transaction.Transactional;


public interface StudentRepository extends JpaRepository<Student, Integer>
{
  @Query("select s from Student s where s.email=?1 and s.password=?2")
	public Student checkstdlogin(String email,String pwd);
  
	@Query("update Student s set s.status=?1 where s.id=?2 ")
	@Modifying // DML
	@Transactional // auto commit
	public int updatestustatus(String status, int sid);
	
	@Query("delete from Student s where s.id = ?1")
	@Modifying // DML
	@Transactional // auto commit
	public int deletestubyid(int sid);
	
	@Query("select s from Student s where s.id = ?1")
  public List<Student> viewstudentbyid(int id);
}