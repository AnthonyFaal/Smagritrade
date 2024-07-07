import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../models/weather.dart';
import '../../services/WeatherService.dart';
import '../../widgets/TopBar/topbarWidget.dart';
import 'Farms/FarmList.dart';
import 'package:intl/intl.dart';
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   bool isCameraActivated = true; // Initial state is activated
  final WeatherService weatherService = WeatherService();
  Weather? weather;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _determinePosition().then((position) {
      fetchWeather(position.latitude, position.longitude);
    });
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition();
  }

 void fetchWeather(double latitude, double longitude) async {
  if (!mounted) return; // Check if the widget is still mounted
  setState(() {
    isLoading = true;
  });

  try {
    Weather fetchedWeather = await weatherService.fetchWeatherByLocation(latitude, longitude);
    if (mounted) {
      setState(() {
        weather = fetchedWeather;
      });
    }
  } catch (e) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error fetching weather data')));
    }
  } finally {
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }
}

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
              top: 390,
              left: 10,
              right: 10,
              child: _buildCameraSection(),
            ),
            Positioned(
              top: 435,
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
          color: textcolor,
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
      child: weather == null
          ? Center(child: Text('Fetching weather information...'))
          : Column(
              children: [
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
                      DateFormat('EEE, d MMM').format(DateTime.now()),
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.location_on),
                            Text(
                              "${weather!.country}, ${weather!.cityName}",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '${weather!.temperature}°C',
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
                            '${weather!.humidity}%',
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
                              "${weather!.windSpeed} m/s",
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
                            "${weather!.feelsLike}°C",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Feels Like",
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
          child: Text("Add new farm", 
          style: TextStyle(
                fontWeight: FontWeight.bold,
                color: textcolor,
                fontSize: 18)),
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.31,
                vertical: 15),
           ),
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