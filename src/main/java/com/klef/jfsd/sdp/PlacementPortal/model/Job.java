package com.klef.jfsd.sdp.PlacementPortal.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="job_table")
public class Job 
{
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name="job_id")
    private int id;
	@Column(name="job_title",nullable=false,length = 50)
    private String title;
	@Column(name = "description", columnDefinition = "TEXT")
    private String description;
    @Column(name="job_location",nullable=false,length=50)
    private String location;
    @Column(name="job_salary",nullable=false)
    private double salary;
    @Column(name = "requirements", columnDefinition = "TEXT")
    private String requirements;
	public int getId() 
	{
		return id;
	}
	public void setId(int id)
	{
		this.id = id;
	}
	public String getTitle() 
	{
		return title;
	}
	public void setTitle(String title) 
	{
		this.title = title;
	}
	public String getDescription() 
	{
		return description;
	}
	public void setDescription(String description)
	{
		this.description = description;
	}
	public String getLocation()
	{
		return location;
	}
	public void setLocation(String location)
	{
		this.location = location;
	}
	public double getSalary()
	{
		return salary;
	}
	public void setSalary(double salary) 
	{
		this.salary = salary;
	}
	public String getRequirements()
	{
		return requirements;
	}
	public void setRequirements(String requirements) 
	{
		this.requirements = requirements;
	}

}   
   