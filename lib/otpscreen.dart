import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:rgtechinterview/usercreation.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
// import 'package:rgtechinterview/authentication.dart';
// import 'package:rgtechinterview/otpverify.dart';
// import 'package:rgtechinterview/usercreation.dart';

class Screenotp extends StatefulWidget {
  const Screenotp({super.key});

  @override
  State<Screenotp> createState() => _ScreenotpState();
}

class _ScreenotpState extends State<Screenotp> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();

  String? verificationId;

  @override
  Widget build(BuildContext context) {
    // final formkey = GlobalKey<FormState>();
    final screensize = MediaQuery.of(context).size;
    // print(screensize.height);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(screensize.height * .025),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: screensize.height * .05,
                ),
                Text(
                  "OTP",
                  style: TextStyle(
                      color: Colors.red,
                      fontSize: screensize.height * .05,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  "VERIFICATION",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: screensize.height * .05,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: screensize.height * .05,
                ),
                Text(
                  "We will send you One Time Password on this mobile number",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: screensize.height * .04,
                ),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                      hintText: "Mobile Number", border: OutlineInputBorder()),
                ),
                SizedBox(
                  height: screensize.height * .03,
                ),
                Center(
                  child: SizedBox(
                    // width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          _verifyPhoneNumber();
                        },
                        child: Text("Send Code")),
                  ),
                ),
                SizedBox(
                  height: screensize.height * .03,
                ),
                // OtpTextField(

                //   numberOfFields: 4,
                //   fillColor: const Color.fromARGB(255, 229, 228, 228),
                //   filled: true,
                //   onSubmit: (code) {
                //     otp = code;
                //   },
                // ),
                TextField(
                  keyboardType: TextInputType.phone,
                  controller: _codeController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Verification Code",
                  ),
                ),
                SizedBox(
                  height: screensize.height * .03,
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      onPressed: () {
                        _signInWithPhoneNumber();
                        // Navigator.of(context).pushReplacement(MaterialPageRoute(
                        //     builder: (context) => ScreenUserCreation()));
                      },
                      child: Text("Submit")),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // void phoneAuthenticationnumber(String phoneNo) {
  //   authenticationMethods.phoneAuthentication(phoneNo);
  // }

  // void verifyOTP(String otp) async {
  //   var isVerified = await authenticationMethods.verifyOtp(otp);

  //   if (isVerified = true) {
  //     Navigator.of(context)
  //         .pushReplacement(MaterialPageRoute(builder: (context) {
  //       return ScreenUserCreation();
  //     }));
  //   }
  // }
   void _verifyPhoneNumber() async {
    await _auth.verifyPhoneNumber(
      phoneNumber: _phoneController.text,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
        // Handle auto sign-in
      },
      verificationFailed: (FirebaseAuthException e) {
        if (e.code == 'invalid-phone-number') {
          print('The provided phone number is not valid.');
        }
        // Handle other errors
      },
      codeSent: (String verificationId, int? resendToken) {
        this.verificationId = verificationId;
        // Update UI to show code input field
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        this.verificationId = verificationId;
      },
    );
  }

  void _signInWithPhoneNumber() async {
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: verificationId!,
      smsCode: _codeController.text,
    );

    await _auth.signInWithCredential(credential);
     Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => ScreenUserCreation()));

    // Handle sign-in
  }
}
