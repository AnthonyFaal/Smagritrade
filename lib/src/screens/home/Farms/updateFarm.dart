import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../models/Farm.dart';
import '../../../services/FarmService.dart';
import '../../../shared/constants.dart';
import '../../../shared/loading.dart';
import '../../../widgets/farm_field.dart';
import 'AddFarm.dart';



class UpdateFarmScreen extends StatefulWidget {
  final Farm farm;
 
  UpdateFarmScreen({required this.farm});

  @override
  _UpdateFarmScreenState createState() => _UpdateFarmScreenState();
}

class _UpdateFarmScreenState extends State<UpdateFarmScreen> {
  File? _image;
  TextEditingController _nameController = TextEditingController();
  TextEditingController _sizeController = TextEditingController();
  TextEditingController _locationController = TextEditingController();
  FarmService _farmService = FarmService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.farm.name;
    _sizeController.text = widget.farm.size;
    _locationController.text = widget.farm.location;
  }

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

void _updateFarm() async {
  String name = _nameController.text.trim();
  String size = _sizeController.text.trim();
  String location = _locationController.text.trim();

  if (name.isEmpty || size.isEmpty || location.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Please fill all fields.'),
        duration: Duration(seconds: 2),
      ),
    );
    return;
  }

  setState(() {
    _isLoading = true;
  });

  try {
    String imageUrl = _image != null ? await _farmService.uploadImageToFirebase(_image!) : widget.farm.farmImage;
    await _farmService.updateFarm(widget.farm.farmId, imageUrl, name, size, location); // Pass farm ID
    setState(() {
      _isLoading = false;
    });
    Navigator.pop(context);
  } catch (e) {
    print('Error updating farm: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error updating farm. Please try again.'),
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
      body: _isLoading
          ? Loading()
          : SingleChildScrollView(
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
                        SizedBox(height: 10),
                        CustomFarmTextField(
                          controller: _nameController,
                          hintText: 'Farm one',
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Size",
                          style: labelstyle,
                        ),
                        SizedBox(height: 10),
                        CustomFarmTextField(
                          controller: _sizeController,
                          hintText: '3.4 hectares',
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Location",
                          style: labelstyle,
                        ),
                        SizedBox(height: 10),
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
                            border: Border.all(color: primaryColor, width: 2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: _image != null
                                ? Image.file(
                                    _image!,
                                    fit: BoxFit.cover,
                                  )
                                : Image.network(
                                    widget.farm.farmImage,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                        SizedBox(height: 20),
                        GestureDetector(
                          onTap: _takePicture,
                          child: Center(
                            child: Text(
                              'Change Image',
                              style: TextStyle(
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 40),
                        Center(
                          child: ElevatedButton(
                            onPressed: _updateFarm,
                            child: Text("Update Farm",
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
