// import 'dart:convert';
//
// import 'package:call_me_app_try_1/homepage.dart';
// import 'package:call_me_app_try_1/registration/verify_your_identity.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:pin_code_fields/pin_code_fields.dart';
// import 'package:lottie/lottie.dart';
//
// class registration_otp_screen extends StatefulWidget {
//   final String phoneNumber;
//
//    registration_otp_screen({super.key, required this.phoneNumber});
//
//   @override
//   State<registration_otp_screen> createState() => _registration_otp_screenState();
// }
//
// class _registration_otp_screenState extends State<registration_otp_screen> {
//   final TextEditingController otpController = TextEditingController();
//   bool isLoading = false;
//
//   Future<void> verifyOtp() async {
//     final otp = otpController.text;
//
//     if (otp.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Please enter the OTP")),
//       );
//       return;
//     }
//
//     setState(() {
//       isLoading = true;
//     });
//
//     try {
//       final response = await http.post(
//         Uri.parse('http://192.168.0.104:5000/api/registrationOtpVerify'),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "phoneNumber": widget.phoneNumber,
//           "otp": otp,
//         }),
//       );
//
//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("OTP verified successfully")),
//         );
//
//         // Navigate to VerifyIdentityScreen instead of HomePage
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (context) => VerifyIdentityScreen(),
//           ),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Invalid OTP")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: $e")),
//       );
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     // return Scaffold(
//     //   appBar: AppBar(title: Text("Enter OTP")),
//     //   body: Padding(
//     //     padding: EdgeInsets.all(20),
//     //     child: Column(
//     //       children: [
//     //         TextField(
//     //           controller: otpController,
//     //           keyboardType: TextInputType.number,
//     //           decoration: InputDecoration(
//     //             labelText: "Enter OTP",
//     //             border: OutlineInputBorder(),
//     //             prefixIcon: Icon(Icons.lock),
//     //           ),
//     //         ),
//     //         SizedBox(height: 20),
//     //         isLoading
//     //             ? CircularProgressIndicator()
//     //             : ElevatedButton(
//     //           onPressed: verifyOtp,
//     //           child: Text("Verify OTP"),
//     //         ),
//     //       ],
//     //     ),
//     //   ),
//     // );
//     return Scaffold(
//       backgroundColor: Colors.white,
//       // appBar: AppBar(title: Text("Enter OTP")),
//       body: Padding(
//         padding: EdgeInsets.only(top: 100, right: 20, left: 20),
//         child: Center(
//           child: Column(
//             // mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "Verify Account",
//                 style: TextStyle(
//                     color: Colors.black,
//                     fontSize: 40,
//                     fontWeight: FontWeight.bold),
//               ),
//               Text(
//                 "Code has been sent to ${widget.phoneNumber} ",
//                 style: TextStyle(
//                     color: Colors.grey,
//                     fontSize: 17,
//                     fontWeight: FontWeight.bold),
//               ),
//               Text(
//                 "Enter Code for verify your account",
//                 style: TextStyle(
//                     color: Colors.grey,
//                     fontSize: 17,
//                     fontWeight: FontWeight.bold),
//               ),
//               // SizedBox(height: 20,),
//               Lottie.asset("assets/otp.json", width: 400),
//
//               PinCodeTextField(
//                 appContext: context,
//                 length: 6,
//                 controller: otpController,
//                 keyboardType: TextInputType.number,
//                 onChanged: (value) {
//                   if (value.length == 6) {
//                     verifyOtp();
//                   }
//                 },
//                 pinTheme: PinTheme(
//                   shape: PinCodeFieldShape.box,
//                   borderRadius: BorderRadius.circular(5),
//                   fieldHeight: 60,
//                   fieldWidth: 50,
//                   activeFillColor: Colors.white,
//                   inactiveFillColor: Colors.grey[300],
//                   selectedFillColor: Colors.white,
//                   inactiveColor: Colors.grey,
//                   selectedColor: Colors.blue,
//                   activeColor: Colors.blue,
//                 ),
//                 backgroundColor: Colors.transparent,
//                 enableActiveFill: true,
//               ),
//               // SizedBox(height: 20),
//               isLoading ? CircularProgressIndicator() : Container(),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   TextButton(onPressed: (){}, child: Text(
//                     "Re-send OTP",
//                     style: TextStyle(
//                         color: Colors.black,
//                         fontSize: 15,
//                         fontWeight: FontWeight.bold),
//                   ),),
//
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert';
import 'package:call_me_app_try_1/homepage.dart';
import 'package:call_me_app_try_1/registration/verify_your_identity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:lottie/lottie.dart';

class RegistrationOtpScreen extends StatefulWidget {
  final String phoneNumber;

  RegistrationOtpScreen({super.key, required this.phoneNumber});

  @override
  State<RegistrationOtpScreen> createState() => _RegistrationOtpScreenState();
}

class _RegistrationOtpScreenState extends State<RegistrationOtpScreen> {
  final TextEditingController otpController = TextEditingController();
  bool isLoading = false;

  Future<void> verifyOtp() async {
    final otp = otpController.text;

    if (otp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter the OTP")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('http://192.168.0.104:5000/api/registrationOtpVerify'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "phoneNumber": widget.phoneNumber,
          "otp": otp,
        }),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("OTP verified successfully")),
        );
        print(response.body);

        // Navigate to Homepage
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => VerifyIdentityScreen(),
        //   ),
        // );
      } else if( response.statusCode == 500) {
        print(response.body);
      }

      else {
        final responseBody = jsonDecode(response.body);
        print(responseBody);
        final errorMessage = responseBody['error'] ?? 'Invalid OTP';
        print(errorMessage);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage)),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
      print(e);
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.only(top: 100, right: 20, left: 20),
        child: Center(
          child: Column(
            children: [
              Text(
                "Verify Account",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 40,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                "Code has been sent to ${widget.phoneNumber} ",
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 17,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                "Enter Code to verify your account",
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 17,
                    fontWeight: FontWeight.bold),
              ),
              Lottie.asset("assets/otp.json", width: 400),
              PinCodeTextField(
                appContext: context,
                length: 6,
                controller: otpController,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  if (value.length == 6) {
                    verifyOtp();
                  }
                },
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(5),
                  fieldHeight: 60,
                  fieldWidth: 50,
                  activeFillColor: Colors.white,
                  inactiveFillColor: Colors.grey[300],
                  selectedFillColor: Colors.white,
                  inactiveColor: Colors.grey,
                  selectedColor: Colors.blue,
                  activeColor: Colors.blue,
                ),
                backgroundColor: Colors.transparent,
                enableActiveFill: true,
              ),
              isLoading ? CircularProgressIndicator() : Container(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Re-send OTP",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}