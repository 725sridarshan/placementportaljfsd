package com.klef.jfsd.sdp.PlacementPortal.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "application_table")
public class Application {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "app_id")
    private int id;

    @ManyToOne
    @JoinColumn(name = "job_id", nullable = false)
    private Job job;  // This links to the Job entity

    @Column(name = "app_email", nullable = false, unique = true, length = 50)
    private String mail;

    @Column(name = "app_date", nullable = false)
    private LocalDateTime applicationDate;

    // Additional fields from the Job model for storing job-related info
    @Column(name = "job_title", nullable = false, length = 50)
    private String jobTitle;

    @Column(name = "job_description", columnDefinition = "TEXT")
    private String jobDescription;

    @Column(name = "job_location", nullable = false, length = 50)
    private String jobLocation;

    @Column(name = "job_salary", nullable = false)
    private double jobSalary;

    @Column(name = "job_requirements", columnDefinition = "TEXT")
    private String jobRequirements;

    // Getters and setters

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Job getJob() {
        return job;
    }

    public void setJob(Job job) {
        this.job = job;
        if (job != null) {
            this.jobTitle = job.getTitle();
            this.jobDescription = job.getDescription();
            this.jobLocation = job.getLocation();
            this.jobSalary = job.getSalary();
            this.jobRequirements = job.getRequirements();
        }
    }

    public String getMail() {
        return mail;
    }

    public void setMail(String mail) {
        this.mail = mail;
    }

    public LocalDateTime getApplicationDate() {
        return applicationDate;
    }

    public void setApplicationDate(LocalDateTime applicationDate) {
        this.applicationDate = applicationDate;
    }

    public String getJobTitle() {
        return jobTitle;
    }

    public void setJobTitle(String jobTitle) {
        this.jobTitle = jobTitle;
    }

    public String getJobDescription() {
        return jobDescription;
    }

    public void setJobDescription(String jobDescription) {
        this.jobDescription = jobDescription;
    }

    public String getJobLocation() {
        return jobLocation;
    }

    public void setJobLocation(String jobLocation) {
        this.jobLocation = jobLocation;
    }

    public double getJobSalary() {
        return jobSalary;
    }

    public void setJobSalary(double jobSalary) {
        this.jobSalary = jobSalary;
    }

    public String getJobRequirements() {
        return jobRequirements;
    }

    public void setJobRequirements(String jobRequirements) {
        this.jobRequirements = jobRequirements;
    }

}
