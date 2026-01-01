package com.jobprofile.model;

import java.sql.Date;

public class JobProfile {
    private int id;
    private String CName;
    private String jobTitle;
    private String experience;
    private String salary;
    private String minPercentage;
    private String yop;
    private int NoOfVac;
    private Date LastDate;
    private String criteria;
    private String description;

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCName() { return CName; }
    public void setCName(String cName) { this.CName = cName; }

    public String getJobTitle() { return jobTitle; }
    public void setJobTitle(String jobTitle) { this.jobTitle = jobTitle; }

    public String getExperience() { return experience; }
    public void setExperience(String experience) { this.experience = experience; }

    public String getSalary() { return salary; }
    public void setSalary(String salary) { this.salary = salary; }

    public String getMinPercentage() { return minPercentage; }
    public void setMinPercentage(String minPercentage) { this.minPercentage = minPercentage; }

    public String getYop() { return yop; }
    public void setYop(String yop) { this.yop = yop; }

    public int getNoOfVac() { return NoOfVac; }
    public void setNoOfVac(int noOfVac) { this.NoOfVac = noOfVac; }

    public Date getLastDate() { return LastDate; }
    public void setLastDate(Date lastDate) { this.LastDate = lastDate; }

    public String getCriteria() { return criteria; }
    public void setCriteria(String criteria) { this.criteria = criteria; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
