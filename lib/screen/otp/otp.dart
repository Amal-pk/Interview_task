import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:interview_task/screen/Profile/profile.dart';
import 'package:interview_task/service/get_verify_otp.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String otp = '';
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          const Center(
            child: Text(
              'Enter your OTP',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          OtpTextField(
            fieldWidth: 60,
            numberOfFields: 4,
            borderColor: Color(0xFF512DA8),
            showFieldAsBox: true,
            onCodeChanged: (String code) {
              //handle validation or checks here
            },
            onSubmit: (String verificationCode) {
              otp = verificationCode;
            }, // end onSubmit
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Edit'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    otpVerifyPost(otp: otp);
                    if (otp == '1234') {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (context) => ProfileScreen(),
                        ),
                        (Route<dynamic> route) => false,
                      );
                    } else {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text("Verification Code"),
                            content: Text(
                              'Code entered is $otp. Please enter the correct code.',
                            ),
                          );
                        },
                      );
                    }
                  },
                  child: Text('Verify'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
