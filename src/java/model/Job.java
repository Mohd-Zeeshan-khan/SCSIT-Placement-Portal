package model;

public class Job {

    private String company;
    private String title;
    private String location;
    private String description;
    private String employmentType;
    private String applyLink;
    private String postedDate;
    private String logo;
    private String skills;
    private String education;
    private String jobLevel;

    public Job() {
    }

    public Job(String company, String title,
               String location, String description,
               String employmentType, String applyLink,
               String postedDate, String logo,
               String skills, String education,
               String jobLevel) {

        this.company = company;
        this.title = title;
        this.location = location;
        this.description = description;
        this.employmentType = employmentType;
        this.applyLink = applyLink;
        this.postedDate = postedDate;
        this.logo = logo;
        this.skills = skills;
        this.education = education;
        this.jobLevel = jobLevel;
    }

    public String getCompany() {
        return company;
    }

    public void setCompany(String company) {
        this.company = company;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getEmploymentType() {
        return employmentType;
    }

    public void setEmploymentType(String employmentType) {
        this.employmentType = employmentType;
    }

    public String getApplyLink() {
        return applyLink;
    }

    public void setApplyLink(String applyLink) {
        this.applyLink = applyLink;
    }

    public String getPostedDate() {
        return postedDate;
    }

    public void setPostedDate(String postedDate) {
        this.postedDate = postedDate;
    }

    public String getLogo() {
        return logo;
    }

    public void setLogo(String logo) {
        this.logo = logo;
    }

    public String getSkills() {
        return skills;
    }

    public void setSkills(String skills) {
        this.skills = skills;
    }

    public String getEducation() {
        return education;
    }

    public void setEducation(String education) {
        this.education = education;
    }

    public String getJobLevel() {
        return jobLevel;
    }

    public void setJobLevel(String jobLevel) {
        this.jobLevel = jobLevel;
    }
}