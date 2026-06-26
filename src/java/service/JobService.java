package service;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import com.google.gson.Gson;
import java.util.ArrayList;
import java.util.List;

import model.Job;
import model.api.JobApiResponse;
import model.api.JobData;

public class JobService {
    
    // TODO: Move API_KEY to configuration before deployment
    private static final String API_KEY =
            "a95c33f79amsh8a88d231dd01485p11b038jsnc83033296a81";

    private static final String API_HOST =
            "jsearch.p.rapidapi.com";

    public String searchJobs(String keyword)
            throws IOException, InterruptedException {

        String encodedKeyword =
        URLEncoder.encode(
                keyword,
                StandardCharsets.UTF_8);

     String url =
    "https://jsearch.p.rapidapi.com/search?query="
    + encodedKeyword
    + "&num_pages=1";

        HttpRequest request =
                HttpRequest.newBuilder()
                        .uri(URI.create(url))
                        .header("X-RapidAPI-Key", API_KEY)
                        .header("X-RapidAPI-Host", API_HOST)
                        .GET()
                        .build();

        HttpClient client =
                HttpClient.newHttpClient();

        HttpResponse<String> response =
                client.send(
                        request,
                        HttpResponse.BodyHandlers.ofString()
                );
        System.out.println(response.body());
        return response.body();
    }
    
    public List<Job> getJobs(String keyword)
        throws IOException, InterruptedException {

    String json = searchJobs(keyword);

    Gson gson = new Gson();

    JobApiResponse apiResponse =
            gson.fromJson(
                    json,
                    JobApiResponse.class);

    List<Job> jobs = new ArrayList<>();

    if (apiResponse != null
            && apiResponse.getData() != null) {

        for (JobData data : apiResponse.getData()) {

            Job job = new Job();

            job.setCompany(
                    data.getEmployer_name());

            job.setTitle(
                    data.getJob_title());

            job.setLocation(
                    data.getJob_location());

            job.setDescription(
                    data.getJob_description());

            job.setEmploymentType(
                    data.getJob_employment_type());

            job.setApplyLink(
                    data.getJob_apply_link());

            job.setPostedDate(
                    data.getJob_posted_at());

            job.setLogo(
                    data.getEmployer_logo());

            job.setEducation(
                    data.getJob_required_education() != null
                    ? data.getJob_required_education()
                    : "N/A");

            job.setJobLevel("N/A");

            if (data.getJob_required_skills() != null) {

                job.setSkills(
                        String.join(
                                ", ",
                                data.getJob_required_skills()));

            } else {

                job.setSkills("N/A");
            }

            jobs.add(job);
        }
    }

    return jobs;
}
}