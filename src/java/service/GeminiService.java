package service;

import util.AppConfig;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.google.gson.JsonArray;

public class GeminiService {

    public String analyzeResume(String resumeText)
            throws IOException, InterruptedException {

        String prompt =
        "You are an Expert Technical Recruiter and Senior ATS Analyzer.\n\n"
        + "Analyze the provided resume and provide a highly detailed, comprehensive, and professional evaluation.\n\n"
        + "CRITICAL RULES:\n"
        + "1. DO NOT use markdown formatting (no asterisks, no hashes, no bolding).\n"
        + "2. Use standard plain text only.\n"
        + "3. Present all list items using standard dashes (-) as bullet points.\n"
        + "4. Provide in-depth explanations for every section, not just brief one-word lists. Be thorough.\n"
        + "5. Leave exactly one blank line before and after each heading.\n\n"
        + "Provide the output strictly using these EXACT headings and structure:\n\n"
        + "ATS SCORE\n"
        + "[Provide a numeric score out of 100. Write a detailed 3-4 sentence paragraph explaining the score, evaluating formatting, keyword optimization, readability, and overall impact.]\n\n"
        + "SKILLS FOUND\n"
        + "- [Categorize and list 8-10 technical and soft skills found. Briefly explain how they demonstrate the candidate's core competencies based on the resume content.]\n\n"
        + "MISSING SKILLS\n"
        + "- [List 4-5 relevant skills or technologies currently missing. Explain WHY each is critical for modern industry standards based on the candidate's chosen career path.]\n\n"
        + "RECOMMENDED ROLES\n"
        + "- [List 3-4 job titles. Next to each title, provide a 1-2 sentence explanation of why the candidate is a strong fit based on their specific projects, degree, or skill set.]\n\n"
        + "LEARNING ROADMAP\n"
        + "- [Immediate Goals (0-3 Months): Provide 2 specific, detailed actions or projects to build missing foundational skills.]\n"
        + "- [Long-term Goals (3-6 Months): Provide 2 specific, detailed actions for advanced certifications, frameworks, or deployment practices to make them industry-ready.]\n\n"
        + "RESUME IMPROVEMENTS\n"
        + "- [Provide 4-5 highly specific, actionable suggestions. Give examples of how to rewrite current project bullet points to include quantifiable metrics, and detail any specific phrasing or formatting fixes needed for better ATS readability.]\n\n"
        + "RESUME TEXT TO ANALYZE:\n"
        + resumeText;

        String requestBody =
                "{"
                + "\"contents\":[{"
                + "\"parts\":[{"
                + "\"text\":\""
                + prompt.replace("\"", "\\\"")
                + "\""
                + "}]"
                + "}]"
                + "}";

        // Fetching API key dynamically from config.properties
        String apiKey = AppConfig.getProperty("gemini.api.key");

        String url =
                "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key="
                + apiKey;

        HttpRequest request =
                HttpRequest.newBuilder()
                        .uri(URI.create(url))
                        .header("Content-Type", "application/json")
                        .POST(HttpRequest.BodyPublishers.ofString(requestBody))
                        .build();

        HttpClient client = HttpClient.newHttpClient();

        HttpResponse<String> response =
                client.send(request, HttpResponse.BodyHandlers.ofString());

        if(response.statusCode() == 503){
            Thread.sleep(5000);
            response = client.send(request, HttpResponse.BodyHandlers.ofString());
        }

        String responseBody = response.body();
        System.out.println(response.body());

        if(responseBody.contains("\"code\": 503")){
            return "AI service is busy right now. Please try again after a few seconds.";
        }

        JsonObject json = JsonParser.parseString(response.body()).getAsJsonObject();

        if(!json.has("candidates")){
            return response.body();
        }

        JsonArray candidates = json.getAsJsonArray("candidates");

        if(candidates.size() == 0){
            return "No analysis generated.";
        }

        JsonObject candidate = candidates.get(0).getAsJsonObject();
        JsonObject content = candidate.getAsJsonObject("content");
        JsonArray parts = content.getAsJsonArray("parts");

        return parts.get(0).getAsJsonObject().get("text").getAsString();
    }
}