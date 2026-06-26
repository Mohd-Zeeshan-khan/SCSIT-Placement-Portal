package test;

import service.GeminiService;
import service.ResumePdfService;

public class TestGemini {

    public static void main(String[] args)
            throws Exception {

        GeminiService service =
                new GeminiService();

        ResumePdfService pdfService =
        new ResumePdfService();

String resumeText =
        pdfService.extractText(
                "C:/resume_uploads/Resume (3).pdf");

String result =
        service.analyzeResume(
                resumeText);

//System.out.println(result);

        System.out.println(result);
    }
}