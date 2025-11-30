// import 'dart:io';
// import 'package:call_me_app_try_1/homepage.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
//
// class SelfieVerificationScreen extends StatefulWidget {
//   @override
//   _SelfieVerificationScreenState createState() => _SelfieVerificationScreenState();
// }
//
// class _SelfieVerificationScreenState extends State<SelfieVerificationScreen> {
//   final ImagePicker _picker = ImagePicker();
//   File? _capturedImage;
//
//   @override
//   void initState() {
//     super.initState();
//     _openCamera();
//   }
//
//   Future<void> _openCamera() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.camera);
//
//     if (image != null) {
//       setState(() {
//         _capturedImage = File(image.path);
//       });
//     } else {
//       Navigator.pop(context); // Close screen if user cancels
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: _capturedImage == null
//           ? Center(child: CircularProgressIndicator()) // Show loading while camera opens
//           : Stack(
//         children: [
//           Positioned.fill(
//             child: Image.file(
//               _capturedImage!,
//               fit: BoxFit.cover, // Show the image in full screen
//             ),
//           ),
//           Positioned(
//             bottom: 40,
//             left: 20,
//             right: 20,
//             child: ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                     builder: (context) => UserListScreen(),
//                 ),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.white,
//                 foregroundColor: Colors.black,
//                 padding: EdgeInsets.symmetric(vertical: 15),
//                 textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               child: Text("Continue"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:call_me_app_try_1/homepage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

// import 'homepage.dart';  // Ensure the correct import path for navigation

class SelfieVerificationScreen extends StatefulWidget {
  @override
  _SelfieVerificationScreenState createState() => _SelfieVerificationScreenState();
}

class _SelfieVerificationScreenState extends State<SelfieVerificationScreen> {
  final ImagePicker _picker = ImagePicker();
  File? _capturedImage;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _requestPermissions().then((_) => _openCamera());
  }

  // ✅ Request necessary permissions
  Future<void> _requestPermissions() async {
    await Permission.camera.request();
    await Permission.storage.request();
  }

  // ✅ Open camera to capture selfie
  Future<void> _openCamera() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);

      if (image != null) {
        setState(() {
          _capturedImage = File(image.path);
          _isLoading = false;
        });
      } else {
        _handleCameraFailure();
      }
    } catch (e) {
      _handleCameraFailure();
    }
  }

  // ✅ Handle camera failure gracefully
  void _handleCameraFailure() {
    setState(() {
      _isLoading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Camera capture failed. Please try again.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: _isLoading
            ? Center(child: CircularProgressIndicator())
            : _capturedImage == null
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "No image captured",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _openCamera,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                ),
                child: Text("Retry"),
              ),
            ],
          ),
        )
            : Stack(
          children: [
            Positioned.fill(
              child: Image.file(
                _capturedImage!,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              bottom: 40,
              left: 20,
              right: 20,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => UserListScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: Text("Continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
