// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:http/http.dart' as http;
//
// class VerifyIdentityScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Verify Your Identity',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//               SizedBox(height: 16),
//               Text(
//                 "To ensure a safe and authentic community, we require a live selfie during signup. This photo helps us verify your identity and avoid catfishing. Here's how it works:",
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.black87,
//                 ),
//               ),
//               SizedBox(height: 32),
//               _buildInstruction('Take a live selfie using your camera.'),
//               _buildInstruction(
//                   'This photo cannot be deleted but can be changed anytime.'),
//               _buildInstruction(
//                   'An authenticity symbol (a star at the top right corner) will indicate verified photos.'),
//               _buildInstruction(
//                   'Our AI and facial recognition technology will handle the verification process.'),
//               Spacer(),
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => SelfieVerificationScreen(),
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     overlayColor: Colors.black,
//                     backgroundColor: Colors.black,
//                     padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: Text(
//                     'Take Picture',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInstruction(String text) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 16),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text('• ', style: TextStyle(fontSize: 16, color: Colors.black87)),
//           Expanded(
//             child: Text(
//               text,
//               style: TextStyle(fontSize: 16, color: Colors.black87),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // import 'dart:convert';
// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:permission_handler/permission_handler.dart';
//
// class SelfieVerificationScreen extends StatefulWidget {
//   @override
//   _SelfieVerificationScreenState createState() =>
//       _SelfieVerificationScreenState();
// }
//
// class _SelfieVerificationScreenState extends State<SelfieVerificationScreen> {
//   final ImagePicker _picker = ImagePicker();
//   XFile? _profilePhoto;
//   String? _validationMessage;
//
//   Future<void> _takeSelfie() async {
//     final status = await Permission.camera.request();
//     if (!status.isGranted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Camera permission is required')),
//       );
//       return;
//     }
//
//     try {
//       final XFile? photo = await _picker.pickImage(
//         source: ImageSource.camera,
//         preferredCameraDevice: CameraDevice.front,
//       );
//
//       if (photo != null) {
//         setState(() {
//           _profilePhoto = photo;
//           _validationMessage = null;
//         });
//
//         // Upload selfie to the backend for validation
//         await _uploadSelfie(File(photo.path));
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to take selfie: $e')),
//       );
//     }
//   }
//
//   Future<void> _uploadSelfie(File imageFile) async {
//     var request = http.MultipartRequest(
//         'POST', Uri.parse('http://your-backend-url/upload-selfie'));
//
//     request.files.add(await http.MultipartFile.fromPath('selfie', imageFile.path));
//
//     var response = await request.send();
//     var responseData = await response.stream.bytesToString();
//     var jsonResponse = jsonDecode(responseData);
//
//     setState(() {
//       _validationMessage = jsonResponse['message'];
//     });
//
//     if (!jsonResponse['success']) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(jsonResponse['message'])),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           if (_profilePhoto != null)
//             Container(
//               width: double.infinity,
//               height: double.infinity,
//               child: Image.file(
//                 File(_profilePhoto!.path),
//                 fit: BoxFit.cover,
//               ),
//             ),
//           SafeArea(
//             child: Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       IconButton(
//                         icon: Icon(Icons.arrow_back, color: Colors.white),
//                         onPressed: () => Navigator.pop(context),
//                       ),
//                       Text(
//                         'Take Selfie',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       SizedBox(width: 40),
//                     ],
//                   ),
//                 ),
//                 Spacer(),
//                 if (_validationMessage != null)
//                   Padding(
//                     padding: EdgeInsets.all(10),
//                     child: Text(
//                       _validationMessage!,
//                       style: TextStyle(color: Colors.white, fontSize: 16),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 Padding(
//                   padding: EdgeInsets.all(20),
//                   child: ElevatedButton(
//                     onPressed: _takeSelfie,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue[700],
//                       minimumSize: Size(double.infinity, 50),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: Text(
//                       _profilePhoto == null ? 'Take Selfie' : 'Retake Selfie',
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
// class AddMorePhotosScreen extends StatefulWidget {
//   final XFile profilePhoto;
//
//   AddMorePhotosScreen({required this.profilePhoto});
//
//   @override
//   _AddMorePhotosScreenState createState() => _AddMorePhotosScreenState();
// }
//
// class _AddMorePhotosScreenState extends State<AddMorePhotosScreen> {
//   final ImagePicker _picker = ImagePicker();
//   List<XFile> _additionalPhotos = [];
//   final int maxAdditionalPhotos = 5;
//
//   Future<void> _pickImage() async {
//     if (_additionalPhotos.length >= maxAdditionalPhotos) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('You can only add up to 5 additional photos')),
//       );
//       return;
//     }
//
//     try {
//       final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
//       if (image != null) {
//         setState(() {
//           _additionalPhotos.add(image);
//         });
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to pick image: $e')),
//       );
//     }
//   }
//
//   void _removePhoto(int index) {
//     setState(() {
//       _additionalPhotos.removeAt(index);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               // Handle skip action
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => NextScreen()),
//               );
//             },
//             child: Text('Skip', style: TextStyle(color: Colors.black)),
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Add more images',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: 8),
//             Text(
//               'Add more images to find match easily',
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.black54,
//               ),
//             ),
//             SizedBox(height: 24),
//             Expanded(
//               child: GridView.builder(
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                   crossAxisSpacing: 8,
//                   mainAxisSpacing: 8,
//                 ),
//                 itemCount: maxAdditionalPhotos + 1, // +1 for profile photo
//                 itemBuilder: (context, index) {
//                   if (index == 0) {
//                     // Profile photo
//                     return Stack(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(8),
//                             image: DecorationImage(
//                               image: FileImage(File(widget.profilePhoto.path)),
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                           top: 4,
//                           right: 4,
//                           child: Icon(
//                             Icons.star,
//                             color: Colors.blue,
//                             size: 20,
//                           ),
//                         ),
//                       ],
//                     );
//                   } else {
//                     final photoIndex = index - 1;
//                     if (photoIndex < _additionalPhotos.length) {
//                       // Additional photos
//                       return Stack(
//                         children: [
//                           Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(8),
//                               image: DecorationImage(
//                                 image: FileImage(
//                                     File(_additionalPhotos[photoIndex].path)),
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                           Positioned(
//                             top: 4,
//                             right: 4,
//                             child: GestureDetector(
//                               onTap: () => _removePhoto(photoIndex),
//                               child: Container(
//                                 padding: EdgeInsets.all(4),
//                                 decoration: BoxDecoration(
//                                   color: Colors.black54,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: Icon(
//                                   Icons.close,
//                                   size: 16,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       );
//                     } else {
//                       // Add photo placeholder
//                       return GestureDetector(
//                         onTap: _pickImage,
//                         child: Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(8),
//                             border: Border.all(
//                               color: Colors.grey[300]!,
//                               width: 1,
//                             ),
//                           ),
//                           child: Icon(
//                             Icons.add,
//                             color: Colors.blue,
//                             size: 32,
//                           ),
//                         ),
//                       );
//                     }
//                   }
//                 },
//               ),
//             ),
//             SizedBox(height: 20),
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 onPressed: () {
//                   // Handle continue action
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(builder: (context) => NextScreen()),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blue[700],
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Text(
//                   'Continue',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // TODO: Create NextScreen class based on your navigation requirements
// class NextScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         // Implement your next screen
//         );
//   }
// }

import 'dart:convert';

import 'package:call_me_app_try_1/registration/SelfieVerificationScreen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;

class VerifyIdentityScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Verify Your Identity',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "To ensure a safe and authentic community, we require a live selfie during signup. This photo helps us verify your identity and avoid catfishing. Here's how it works:",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 32),
              _buildInstruction('Take a live selfie using your camera.'),
              _buildInstruction(
                  'This photo cannot be deleted but can be changed anytime.'),
              _buildInstruction(
                  'An authenticity symbol (a star at the top right corner) will indicate verified photos.'),
              _buildInstruction(
                  'Our AI and facial recognition technology will handle the verification process.'),
              Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SelfieVerificationScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    overlayColor: Colors.black,
                    backgroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Take Picture',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInstruction(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(fontSize: 16, color: Colors.black87)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}


