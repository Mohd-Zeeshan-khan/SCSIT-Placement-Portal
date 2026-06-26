package test;

import service.ResumePdfService;

public class TestPdf {

    public static void main(String[] args) {

        ResumePdfService service =
                new ResumePdfService();

        String text =
                service.extractText(
                        "C:/resume_uploads/Resume (3).pdf");

        System.out.println(text);
    }
}