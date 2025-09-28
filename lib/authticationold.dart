// import 'package:firebase_auth/firebase_auth.dart';

// class AuthenticationMethods {
//   FirebaseAuth firebaseAuth = FirebaseAuth.instance;
//  var verficationId = '';

 

//   void phoneAuthentication(String phoneNo) async {
//     await firebaseAuth.verifyPhoneNumber(
//         phoneNumber: phoneNo,
//         verificationCompleted: (credentials) async {
//           await firebaseAuth.signInWithCredential(credentials);
//         },
        
//         codeSent: ((verificationId, forceResendingToken) {
//           verficationId = verificationId;
//         }),
//         codeAutoRetrievalTimeout: ((verificationId) {
//           verficationId = verificationId;
//         }
//         ),
//         verificationFailed: (e) {
//           if (e.message== "invalid-phone-number") {
//             print("invalid phone number");
//           } else {
//             print("Something went wrong");
//           }
//         },);
//   }

//   Future<bool> verifyOtp(String otp) async {
//     var credentials = await firebaseAuth.signInWithCredential(PhoneAuthProvider.credential(
//         verificationId: verficationId, smsCode: otp));
//         return credentials.user != null?true:false;
//     // PhoneAuthCredential credential = PhoneAuthProvider.credential(
//     //     verificationId: verficationId, smsCode: otp);
//   }
// }
