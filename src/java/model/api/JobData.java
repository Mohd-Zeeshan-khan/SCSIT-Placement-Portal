package model.api;

import java.util.List;

public class JobData {

    private String employer_name;
    private String employer_logo;

    private String job_title;
    private String job_location;
    private String job_description;

    private String job_employment_type;
    private String job_apply_link;

    private String job_posted_at;

    private List<String> job_required_skills;

    private String job_required_education;

    public String getEmployer_name() {
        return employer_name;
    }

    public String getEmployer_logo() {
        return employer_logo;
    }

    public String getJob_title() {
        return job_title;
    }

    public String getJob_location() {
        return job_location;
    }

    public String getJob_description() {
        return job_description;
    }

    public String getJob_employment_type() {
        return job_employment_type;
    }

    public String getJob_apply_link() {
        return job_apply_link;
    }

    public String getJob_posted_at() {
        return job_posted_at;
    }

    public List<String> getJob_required_skills() {
        return job_required_skills;
    }

    public String getJob_required_education() {
        return job_required_education;
    }
}