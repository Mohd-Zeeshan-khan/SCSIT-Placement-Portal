package service;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.google.gson.JsonArray;


public class GeminiService {

    private static final String API_KEY =
            "\"YOUR_GEMINI_API_KEY\"";
    

    public String analyzeResume(String resumeText)
            throws IOException, InterruptedException {

   String prompt =

"You are an ATS Resume Analyzer.\n\n"

+ "Analyze the following resume.\n\n"

+ "Generate response using ONLY these headings:\n\n"

+ "ATS SCORE\n\n"

+ "SKILLS FOUND\n\n"

+ "MISSING SKILLS\n\n"

+ "RECOMMENDED ROLES\n\n"

+ "LEARNING ROADMAP\n\n"

+ "RESUME IMPROVEMENTS\n\n"

+ "Rules:\n"
+ "- Do not use markdown.\n"
+ "- Do not use # symbols.\n"
+ "- Do not use ** symbols.\n"
+ "- Keep formatting clean.\n"
+ "- Use simple professional text.\n"
+ "- Leave one blank line after each heading.\n\n"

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

        String url =
"https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key="
+ API_KEY;

        HttpRequest request =
                HttpRequest.newBuilder()
                        .uri(URI.create(url))
                        .header("Content-Type",
                                "application/json")
                        .POST(
                                HttpRequest.BodyPublishers
                                        .ofString(requestBody)
                        )
                        .build();

        HttpClient client =
                HttpClient.newHttpClient();

        HttpResponse<String> response =
                client.send(
                        request,
                        HttpResponse.BodyHandlers.ofString()
                );
        if(response.statusCode() == 503){

    Thread.sleep(5000);

    response =
            client.send(
                    request,
                    HttpResponse.BodyHandlers.ofString()
            );
}

       String responseBody = response.body();
       System.out.println(response.body());

if(responseBody.contains("\"code\": 503")){

    return "AI service is busy right now. Please try again after a few seconds.";
}


      

JsonObject json =
        JsonParser.parseString(
                response.body()
        ).getAsJsonObject();

if(!json.has("candidates")){
    return response.body();
}

JsonArray candidates =
        json.getAsJsonArray("candidates");

if(candidates.size() == 0){
    return "No analysis generated.";
}

JsonObject candidate =
        candidates.get(0)
                .getAsJsonObject();

JsonObject content =
        candidate.getAsJsonObject("content");

JsonArray parts =
        content.getAsJsonArray("parts");

return parts.get(0)
        .getAsJsonObject()
        .get("text")
        .getAsString();
    }
}