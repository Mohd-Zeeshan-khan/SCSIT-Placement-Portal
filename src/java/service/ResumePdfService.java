package service;

import java.io.File;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;

public class ResumePdfService {

    public String extractText(String pdfPath) {

        try {

            PDDocument document =
                    PDDocument.load(
                            new File(pdfPath));

            PDFTextStripper stripper =
                    new PDFTextStripper();

            String text =
                    stripper.getText(document);

            document.close();

            return text;

        } catch (Exception e) {

            e.printStackTrace();

            return "";
        }
    }
}