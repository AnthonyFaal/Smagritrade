import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';
import '../../../models/FarmModel.dart';

class FarmDetailsPage extends StatelessWidget {
  final Farm farm;

  FarmDetailsPage({required this.farm});

  @override
  Widget build(BuildContext context) {
    double Stackcontainerlayout =MediaQuery.of(context).size.width/3.3;
    double overallContainerLayout = 150;
    return Scaffold(
      backgroundColor: background_color,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.navigate_before,
          color: Colors.black,
          size: 30,), 
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        elevation: 0,
        backgroundColor: background_color,
      ),
      body: Stack(children: [
        
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.network(
            farm.farmImage,
            width: double.infinity,
            height: 350,
            fit: BoxFit.cover,
          ),),
          
          Positioned(
            top: 300,
            left: 10,
            right: 10,
            child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
           Row(children: [
          Container(
            height: Stackcontainerlayout,
            width: Stackcontainerlayout,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
             color: Colors.white,
              border: Border.all(
              color: primaryColor,
              width: 1 )
      
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 7, top: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Water",
                   style: contTitle,),
                   SizedBox(height:15),
                  Text("${66}%",
                   style: contPercentage,)
                ]),
            ),
          ),
          Spacer(),
           Container(
            height: Stackcontainerlayout,
            width: Stackcontainerlayout,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
             color: Colors.white,
              border: Border.all(
              color: primaryColor,
              width: 1 )
      
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 7, top: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Soil Fertility",
                   style: contTitle,),
                   SizedBox(height:15),
                  Text("${80}%",
                   style: contPercentage,)
                ]),
            ),
          ),
          Spacer(),
           Container(
            height: Stackcontainerlayout,
            width: Stackcontainerlayout,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
             color: Colors.white,
              border: Border.all(
              color: primaryColor,
              width: 1 )
      
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 7, top: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Soil Moisture",
                   style: contTitle,),
                   SizedBox(height:15),
                  Text("${50}%",
                   style: contPercentage,)
                ]),
            ),
          ),
         
           ],),

           SizedBox(height: 15,),
           Text("OVERALL",
           style: TextStyle(
            fontWeight: FontWeight.w500
           ),),
           SizedBox(height: 20,),
           Row(children: [
           Container(
              height: overallContainerLayout - 100,
              width: overallContainerLayout,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                border: Border.all(
                  color: primaryColor,
                  width: 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Card(
                    elevation: 2,
                    shape: CircleBorder(),
                    child: SizedBox(
                      width: 50,
                      height: 50,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: background_color,
                        ),
                        child: Icon(
                          Icons.edit,
                        ),
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      "${farm.name}",
                      style: contTitle.copyWith(
                        fontSize: 15
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ), 
            Spacer(),
          Container(
            height: overallContainerLayout-100,
            width: overallContainerLayout+10,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
             color: Colors.white,
              border: Border.all(
              color: primaryColor,
              width: 1 )
      
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                 Card(
                  elevation: 2,
                  shape: CircleBorder(),
                  child: SizedBox(
                    width: 50,
                    height: 50,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: background_color,
                      ),
                      child: Icon(
                        Icons.landscape,
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Text("${farm.size} hectares",
                   style: contTitle.copyWith(
                    fontSize: 15
                   ),
                   overflow: TextOverflow.ellipsis,),
                ),
               
              ]),
          ),
         
           ],),
         
         SizedBox(height: 15,),
           Text("CONTROL",
           style: TextStyle(
            fontWeight: FontWeight.w500
           ),),
           SizedBox(height: 20,),
           Container(
            height: 50,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(
                color: primaryColor,
                width: 1
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(10)
            ),
            child: Row(children: [
              Icon(Icons.light),
              Text("Lamp"),
              Spacer(),
              Icon(Icons.toggle_off,
              size: 30,
              color: Colors.green,)
            ]),
           )
        ],
      ),
     )
         ],)
    );
  }
}

const contTitle = TextStyle(
  fontWeight: FontWeight.bold
);
const contPercentage = TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: 19
);