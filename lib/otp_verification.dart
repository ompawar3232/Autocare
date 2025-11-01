import 'package:flutter/material.dart';
import 'package:flutter_application_1/reset_passwords.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({super.key});

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  @override
  Widget build(BuildContext context) {
    double sh = MediaQuery.of(context).size.height;
    double sw = MediaQuery.of(context).size.width;
    double baseFont = sw * 0.045; // Base font size for scaling

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_project.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(sw * 0.05),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: sh * 0.05),
                Image.asset(
                  "assets/project_logo.png",
                  height: sh * 0.18,
                  width: sw * 0.5,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: sh * 0.02),
                Text(
                  "Enter Verification Code",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                    fontSize: baseFont * 1.8,
                    color: const Color.fromARGB(255, 194, 194, 194),
                  ),
                ),
                SizedBox(height: sh * 0.01),
                Text(
                  "We have sent a code to your email",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    color: const Color.fromARGB(255, 183, 183, 183),
                    fontSize: baseFont,
                  ),
                ),
                SizedBox(height: sh * 0.07),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _textFieldOTP(
                      first: true,
                      last: false,
                      sw: sw,
                      baseFont: baseFont,
                    ),
                    _textFieldOTP(
                      first: false,
                      last: false,
                      sw: sw,
                      baseFont: baseFont,
                    ),
                    _textFieldOTP(
                      first: false,
                      last: false,
                      sw: sw,
                      baseFont: baseFont,
                    ),
                    _textFieldOTP(
                      first: false,
                      last: true,
                      sw: sw,
                      baseFont: baseFont,
                    ),
                  ],
                ),
                SizedBox(height: sh * 0.1),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const ResetPasswords(),
                      ),
                    );
                  },
                  child: Container(
                    height: sh * 0.06,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 173, 173, 173),
                      borderRadius: BorderRadius.circular(sw * 0.025),
                    ),
                    child: Center(
                      child: Text(
                        "Verify Now",
                        style: Theme.of(
                          context,
                        ).textTheme.headlineSmall!.copyWith(
                          color: Colors.black,
                          fontSize: baseFont * 1.2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: sh * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Didn't receive the code ?",
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall!.copyWith(
                        color: const Color.fromARGB(255, 154, 154, 154),
                        fontSize: baseFont * 0.95,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Resend Code",
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                          fontSize: baseFont * 1.05,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _textFieldOTP({
    bool? first,
    bool? last,
    required double sw,
    required double baseFont,
  }) {
    return Container(
      height: sw * 0.22,
      width: sw * 0.18,
      child: AspectRatio(
        aspectRatio: 1.0,
        child: TextField(
          autofocus: true,
          onChanged: (value) {
            if (value.length == 1 && last == false) {
              FocusScope.of(context).nextFocus();
            }
            if (value.isEmpty && first == false) {
              FocusScope.of(context).previousFocus();
            }
          },
          showCursor: false,
          readOnly: false,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: baseFont * 1.3,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          keyboardType: TextInputType.number,
          maxLength: 1,
          decoration: InputDecoration(
            counter: const Offstage(),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                width: 2,
                color: Color.fromARGB(255, 176, 176, 176),
              ),
              borderRadius: BorderRadius.circular(sw * 0.03),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(width: 2, color: Colors.purple),
              borderRadius: BorderRadius.circular(sw * 0.03),
            ),
          ),
        ),
      ),
    );
  }
}
