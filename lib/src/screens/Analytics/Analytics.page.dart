import 'package:client/src/shared/constants.dart';
import 'package:client/src/widgets/TopBar/topbarWidget.dart';
import 'package:flutter/material.dart';
import 'package:circle_progress_bar/circle_progress_bar.dart';

class AnalyticsScreen extends StatefulWidget {
  @override
  State<AnalyticsScreen> createState() => _AnalytiScreenState();
}

class _AnalytiScreenState extends State<AnalyticsScreen> {
  final List<String> gases= [
    'Nitrogen', 'Potassium', 'Calcium', ];
  final List<String> days = [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday',"Sunday" ];
  @override
  Widget build(BuildContext context) {
    double humidTemp_height =100;
    double humidTemp_width =125;
    double Moisture_pump_height =140;
    double Moisture_pump_width =125;
    Color cont_Color=Colors.white;
    double progessValue =73/100;
    
    return Scaffold(
       backgroundColor: background_color,
      body:Stack(children: [
                 TopBar(),
                 Positioned(
                  top: 220,
                  left: 15,
                  right: 15,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                      Row(
                        children: [
                          Container(
                            height: humidTemp_height,
                            width: humidTemp_width,
                            decoration: BoxDecoration(
                              color: cont_Color,
                              borderRadius: BorderRadius.circular(5)
                            ),
                            child: Row(
                               children: [
                                
                                Padding(
                                  padding: const EdgeInsets.only(top: 15, bottom: 15, left: 15, right: 5),
                                  child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Humidity",
                                      style: headerStyle,),
                                      SizedBox(height: 10,),
                                      Text("${12}%",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 22
                                      ),)
                                    ],
                                  ),
                                ),
                                SizedBox(width: 10,),
                                Image.asset("assets/images/analytics/Frame 229.png")
                              ],
                            ),
                          ),
                          Spacer(),
                           Container(
                            height: humidTemp_height,
                            width: humidTemp_width+55,
                            decoration: BoxDecoration(
                              color: cont_Color,
                              borderRadius: BorderRadius.circular(5)
                            ),
                            child: Row(
                              children: [
                                Padding(
                                 padding: const EdgeInsets.only(top: 15, bottom: 15, left: 15, right: 20),
                                  child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                     mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text("Temperature",
                                        style: headerStyle,),
                                        SizedBox(height: 10),
                                      Text("${32}C",style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 25
                                      ),)
                                    ],
                                  ),
                                ),
                                Image.asset("assets/images/analytics/Group.png")
                              ],
                            ),
                          )
                       
                        ],
                      ),
                     SizedBox(height: 20,),
                  
                      Row(
                        children: [
                          Container(
                            height: Moisture_pump_height,
                            width: Moisture_pump_width+8,
                            decoration: BoxDecoration(
                              color: cont_Color,
                              borderRadius: BorderRadius.circular(5)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text("Soil Moisture",
                                  style: headerStyle,),
                                  SizedBox(height: 5,),
                                 Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox(
                                      width: 70,
                                      child: CircleProgressBar(
                                        foregroundColor: primaryColor,
                                        backgroundColor: Color.fromARGB(255, 25, 247, 244),
                                        value: progessValue,
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          (progessValue * 100).toStringAsFixed(1), // Format to one decimal point
                                          style: TextStyle(fontSize: 16),
                                        ),
                                        Text(
                                          '%',
                                          style: TextStyle(fontSize: 16),
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                  
                                ],
                              ),
                            ),
                          ),
                          Spacer(),
                           Container(
                            height: Moisture_pump_height,
                            width: Moisture_pump_width+55,
                            decoration: BoxDecoration(
                              color: cont_Color,
                              borderRadius: BorderRadius.circular(5)
                            ),
                            child: Padding(
                             padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                 mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text("Pump",
                                    style: headerStyle,),
                                    SizedBox(height: 10),
                                     Row(
                                      children: [
                                        Text("Flow Rate: ",
                                        style: pum_text_Style,),
                                        Text("${40}ltr/hr",
                                        style: pum_Values_Style,)
                                      ],
                                    ),
                                    SizedBox(height: 2),
                                     Row(
                                      children: [
                                        Text("Status: ",
                                        style: pum_text_Style,),
                                        Text("......",
                                        style: pum_Values_Style,)
                                      ],
                                    ),
                                    SizedBox(height: 2),
                                     Row(
                                      children: [
                                        Text("Pressure: ",
                                        style: pum_text_Style,),
                                        Text("${10}bars",
                                        style: pum_Values_Style,)
                                      ],
                                    )
                                   
                                ],
                              ),
                            ),
                          )
                       
                        ],
                      ),
                  
                   SizedBox(height: 20,),
                  Row(
                    children: [
                      DropdownWidget(
                        items: gases,
                        selectedValue: gases.first, // Set the default selected gas to the first index
                        hintText: 'Nutrient',
                        onChanged: (value) {
                          // Handle gas selection
                        },
                        
                      ),
                      SizedBox(width: 16),
                      DropdownWidget(
                        items: days,
                        hintText: 'Select Day',
                        onChanged: (value) {
                          // Handle day selection
                        },
                        selectedValue: days.first,
                      ),
                    ],
                  ),
                  
                ],

               ),
            ))
            ])
      ,
       );
  }
}


class DropdownWidget extends StatelessWidget {
  final List<String> items;
  final String? selectedValue;
  final String hintText;
  final Function(String?) onChanged;

  const DropdownWidget({
    required this.items,
    required this.selectedValue,
    required this.hintText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8),
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedValue,
            items: items.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: onChanged,
            hint: Text(hintText),
          ),
        ),
      ),
    );
  }
}

const headerStyle =TextStyle(
  color: Colors.black45,
  fontWeight: FontWeight.w500,
  fontSize: 16
);

const pum_text_Style =TextStyle(
  fontWeight: FontWeight.w400,
  fontSize: 16
);

const pum_Values_Style =TextStyle(
  color: primaryColor,
  fontWeight: FontWeight.w400,
  fontSize: 16
);

