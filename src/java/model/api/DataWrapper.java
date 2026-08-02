package model.api;

import java.util.List;

public class DataWrapper {

    private List<JobData> jobs;

    public List<JobData> getJobs() {
        return jobs;
    }

    public void setJobs(List<JobData> jobs) {
        this.jobs = jobs;
    }
}