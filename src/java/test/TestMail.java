package test;

import util.EmailUtil;

public class TestMail {

    public static void main(String[] args) {

        boolean sent =
                EmailUtil.sendOTP(
                        "scsitplacementportal@gmail.com",
                        "123456"
                );

        System.out.println(sent);
        
    }
}