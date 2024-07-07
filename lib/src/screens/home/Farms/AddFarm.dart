import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../services/FarmService.dart';
import '../../../shared/constants.dart';
import '../../../shared/loading.dart';
import '../../../widgets/farm_field.dart';

class AddFarmScreen extends StatefulWidget {
@override
_AddFarmScreenState createState() => _AddFarmScreenState();
}

class _AddFarmScreenState extends State<AddFarmScreen> {
  File? _image;
  TextEditingController _nameController = TextEditingController();
  TextEditingController _sizeController = TextEditingController();
  TextEditingController _locationController = TextEditingController();
  FarmService _farmService = FarmService();
  bool _isLoading = false; // Track the loading state

 

  @override
  void dispose() {
    _nameController.dispose();
    _sizeController.dispose();
    _locationController.dispose();
    super.dispose();
  }
 Future<void> _takePicture() async {
    final imagePicker = ImagePicker();
    final pickedFile = await imagePicker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _addFarm() async {
  String name = _nameController.text.trim();
  String size = _sizeController.text.trim();
  String location = _locationController.text.trim();

  if (name.isEmpty || size.isEmpty || location.isEmpty || _image == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Please fill all fields and select an image.'),
        duration: Duration(seconds: 2),
      ),
    );
    return;
  }

  setState(() {
    _isLoading = true;
  });

  try {
    String imageUrl = await _farmService.uploadImageToFirebase(_image!);
    await _farmService.addFarm(imageUrl, name, size, location);

    _nameController.clear();
    _sizeController.clear();
    _locationController.clear();
    setState(() {
      _image = null;
      _isLoading = false;
    });

    Navigator.pop(context);
  } catch (e) {
    print('Error adding farm: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error adding farm. Please try again.'),
        duration: Duration(seconds: 2),
      ),
    );
    setState(() {
      _isLoading = false;
    });
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background_color,
      body:  _isLoading
  ? Loading() 
  :SingleChildScrollView(
        child: Center(
          child: Container(
            margin: EdgeInsets.only(top: 60),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "247 SMAGRITRADE",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  Text(
                    "Farm Profile",
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Name",
                    style: labelstyle,
                  ),
                  SizedBox(height: 10,),
                  CustomFarmTextField(
                    controller: _nameController,
                    hintText: 'Farm one',
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Size",
                    style: labelstyle,
                  ),
                  SizedBox(height: 10,),
                  CustomFarmTextField(
                    controller: _sizeController,
                    hintText: '3.4 hectares',
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Location",
                    style: labelstyle,
                  ),
                  SizedBox(height: 10,),
                  CustomFarmTextField(
                    controller: _locationController,
                    hintText: 'Ghana',
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Farm image",
                    style: labelstyle,
                  ),
                  SizedBox(height: 20),
                  Container(
                    height: 150,
                    width: MediaQuery.of(context).size.width * 0.8,
                    decoration: BoxDecoration(
                      border: Border.all(color: primaryColor,width: 2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Stack(
                        children: [
                          _image != null
                              ? Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  child: Image.file(
                                    _image!,
                                    fit: BoxFit.cover, // Make the image fit within the container
                                  ),
                                )
                              : Container(), // Empty container if _image is null
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: _takePicture,
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.camera_alt_outlined),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 40,),
                  _isLoading
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : Center(
                          child: ElevatedButton(
                            onPressed: _addFarm,
                            child: Text("Add Farm",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 18,
                              ),),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              fixedSize: Size(150, 50),
                            
                            ),
                          ),
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const labelstyle=TextStyle(
  fontSize: 17,
  fontWeight: FontWeight.w600,
);

