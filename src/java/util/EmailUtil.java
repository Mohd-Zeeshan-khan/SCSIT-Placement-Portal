package util;

import java.util.Properties;
import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUtil {

    private static final String FROM_EMAIL =
            "YOUR_EMAIL";

    private static final String APP_PASSWORD =
            "YOUR_APPPASSWORD";

    public static boolean sendOTP(String toEmail, String otp) {

        Properties props = new Properties();

        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        
         System.out.println("Email = " + FROM_EMAIL);
         System.out.println("Password Length = " + APP_PASSWORD.length());

        Session session = Session.getInstance(
                props,
                new Authenticator() {
                    @Override
                    protected PasswordAuthentication
                    getPasswordAuthentication() {

                        return new PasswordAuthentication(
                                FROM_EMAIL,
                                APP_PASSWORD
                        );
                    }
                });

        try {

            Message message =
                    new MimeMessage(session);

            message.setFrom(
                    new InternetAddress(FROM_EMAIL));

            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(toEmail));

            message.setSubject(
                    "SCSIT Placement Portal OTP");

           String htmlMessage =
    "<html>"
  + "<body style='font-family: Arial, sans-serif;'>"
  + "<div style='max-width:600px;margin:auto;"
  + "padding:20px;border:1px solid #ddd;"
  + "border-radius:10px;'>"

  + "<h2 style='color:#2c3e50;'>"
  + "SCSIT Placement Portal"
  + "</h2>"

  + "<p>Hello Student,</p>"

  + "<p>You requested a password reset.</p>"

  + "<p>Your OTP is:</p>"

  + "<h1 style='color:#007bff;'>"
  + otp
  + "</h1>"

  + "<p>This OTP is valid for "
  + "<b>5 minutes</b>.</p>"

  + "<p>If you did not request this, "
  + "please ignore this email.</p>"

  + "<hr>"

  + "<p style='color:gray;'>"
  + "SCSIT Placement Portal Team"
  + "</p>"

  + "</div>"
  + "</body>"
  + "</html>";

message.setContent(htmlMessage, "text/html");

            Transport.send(message);

            return true;

        } catch (MessagingException e) {

            e.printStackTrace();
            return false;
        }
    }
}