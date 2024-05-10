import 'package:client/src/shared/constants.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import '../../../models/FarmModel.dart';
import '../../../services/AuthService.dart';
import '../../../services/FarmService.dart';
import 'Farmsdetails.dart';
import 'package:intl/intl.dart';
import 'updateFarm.dart';

class Farmlist extends StatefulWidget {
  const Farmlist({Key? key});

  @override
  State<Farmlist> createState() => _FarmlistState();
}

class _FarmlistState extends State<Farmlist> {
  final FarmService _farmService = FarmService();
  late Stream<List<Farm>> _farmsStream = Stream.empty();
  Map<String, bool> showOptionsMap = {}; // Map to store showOptions state for each farm

  @override
  void initState() {
    super.initState();
    _loadFarms();
  }

  _loadFarms() async {
    try {
      String? userId = await FirebaseAuthService().getCurrentUserId();
      if (userId != null) {
        setState(() {
          _farmsStream = _farmService.getFarmsByUserId(userId);
        });
      } else {
        print('User ID is null');
      }
    } catch (e) {
      print('Error loading farms: $e');
      setState(() {
        _farmsStream = Stream.error(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Farm>>(
      stream: _farmsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          if (snapshot.error is NoSuchMethodError) {
            return Center(child: Text('Error: Content not available'));
          } else if (snapshot.error is FirebaseException) {
            return Center(child: Text('Error: No internet connection'));
          } else {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
        } else {
          List<Farm>? farms = snapshot.data;

          if (farms == null || farms.isEmpty) {
            return Center(child: Text('No farms available'));
          }

          return ListView.builder(
            itemCount: farms.length,
           itemBuilder: (context, index) => _buildFarmItem(farms[index]), // Pass only one argument
          );
        }
      },
    );
  }

Widget _buildFarmItem(Farm farm) {
  String formattedDate = DateFormat('dd/MM/yyyy').format(farm.date);

  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FarmDetailsPage(farm: farm),
        ),
      );
    },
    child: Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: primaryColor,
                  width: 2,
                ),
                image: DecorationImage(
                  image: NetworkImage(farm.farmImage),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  farm.name,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  formattedDate,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            Spacer(),
            if (showOptionsMap[farm.farmId] == true) // Show options based on showOptionsMap
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      // Open update page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UpdateFarmScreen(farm: farm),
                        ),
                      );
                    },
                    child: Icon(
                      Icons.edit,
                      color: primaryColor,
                      size: 30,
                    ),
                  ),
                  SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      // Delete farm
                      _farmService.deleteFarm(farm.farmId).then((_) {
                        setState(() {
                          // Reset showOptionsMap after deleting
                          showOptionsMap[farm.farmId] = false;
                        });
                      });
                    },
                    child: Icon(
                      Icons.delete,
                      color: Colors.red,
                      size: 30,
                    ),
                  ),
                ],
              ),
            if (showOptionsMap[farm.farmId] != true) // Show more icon if options are hidden
              GestureDetector(
                onTap: () {
                  setState(() {
                    // Toggle options visibility
                    showOptionsMap[farm.farmId] = true;
                  });
                },
                child: Icon(
                  Icons.more_horiz,
                  color: primaryColor,
                  size: 30,
                ),
              ),
          ],
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}
}
