package model.api;

public class JobApiResponse {

    private String status;

    private DataWrapper data;

    public String getStatus() {
        return status;
    }

    public DataWrapper getData() {
        return data;
    }

    public void setData(DataWrapper data) {
        this.data = data;
    }
}