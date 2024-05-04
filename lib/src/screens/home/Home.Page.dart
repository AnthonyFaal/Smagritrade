import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';
import '../../services/LocationDataService.dart';
import '../../widgets/TopBar/topbarWidget.dart';
import '../Farms/FarmList.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   bool isCameraActivated = true; // Initial state is activated
  LocationService _locationService = LocationService();

    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background_color,
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            TopBar(),
            Positioned(
              top: 135,
              left: 10,
              right: 10,
              child: _buildWeatherSection(),
            ),
            Positioned(
              top: 380,
              left: 10,
              right: 10,
              child: _buildCameraSection(),
            ),
            Positioned(
              top: 425,
              left: 10,
              right: 10,
              child: _buildMyFarmsSection(context),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/messages');
        },
        child: Icon(
          Icons.message_outlined,
          size: 30,
        ),
        backgroundColor: primaryColor,
      ),
    );
  }

 
  Widget _buildWeatherSection() {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          // Weather-related UI elements from the original code
          Row(
            children: [
              Text(
                "Today",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 19,
                ),
              ),
              Spacer(),
              Text(
                "Sat, 23 Mar",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 17,
                ),
              ),
            ],
          ),
          // Second section
          Row(
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.location_on),
                      Text(
                        "Ghana, Accra",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "${34}C",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 27,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Container(
                height: 75,
                width: 75,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/home_assets/pngwing.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
          Divider(
            color: Colors.grey,
            thickness: 1.5,
            height: 10,
          ),
          Container(
            height: 70,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/home_assets/Frame.png"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: [
                Column(
                  children: [
                    Text(
                      "69%",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Humidity",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Column(
                    children: [
                      Text(
                        "6 m/s",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Wind",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Column(
                  children: [
                    Text(
                      "+22C",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Soil humidity",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

 Widget _buildCameraSection() {
  return Container(
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Text(
            isCameraActivated ? "Camera Activated" : "Camera Deactivated",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 17,
            ),
          ),
          Spacer(),
          GestureDetector(
            onTap: () {
              setState(() {
                isCameraActivated = !isCameraActivated; // Toggle camera state
              });
            },
            child: Icon(Icons.camera_alt_outlined, size: 30),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                isCameraActivated = !isCameraActivated; // Toggle camera state
              });
            },
            child: Icon(
              isCameraActivated ? Icons.toggle_on : Icons.toggle_off,
              size: 33,
              color: isCameraActivated ? primaryColor : Colors.grey,
            ),
          )
        ],
      ),
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: Colors.white,
    ),
  );
}


 Widget _buildMyFarmsSection(BuildContext context) {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Row(
          children: [
            Text(
              "My Farms",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () {},
              child: Icon(Icons.arrow_forward_ios_outlined),
            )
          ],
        ),
      ),
      _buildFarmlist(),
      Divider(
        color: Colors.grey,
        thickness: 1.5,
        height: 10,
      ),
      Opacity(
        opacity: isCameraActivated ? 1.0 : 0.5,
        child: ElevatedButton(
          onPressed: isCameraActivated
              ? () {
                  Navigator.pushNamed(context, '/addfarm');
                }
              : null,
          child: Text("Add new farm"),
          style: ElevatedButton.styleFrom(
            primary: primaryColor,
            padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.31,
                vertical: 15),
            textStyle: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 18)),
        ),
      ),
      if (!isCameraActivated)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            "Camera is deactivated",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
    ],
  );
}
 Widget _buildFarmlist() {
    return Container(
      height: 175,
      child: Farmlist(),
    );
  }
}