package model.api;

import java.util.List;

public class JobApiResponse {

    private List<JobData> data;

    public List<JobData> getData() {
        return data;
    }

    public void setData(List<JobData> data) {
        this.data = data;
    }
}