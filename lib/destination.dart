import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rgtechinterview/googlemap.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

class _ScreenHomeState extends State<ScreenHome> {
  // final Location initialController = Location();
  // final Location destinationcontroller = Location();

  final LatLng _intial = LatLng(9.266257396487251, 76.78698634834177);
  @override
  Widget build(BuildContext context) {
    final screensize = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(screensize.height * .025),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: screensize.height * .05,
              ),
              Text(
                "BOOK",
                style: TextStyle(
                    color: Colors.red,
                    fontSize: screensize.height * .05,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                "YOUR RIDE",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: screensize.height * .05,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: screensize.height * .05,
              ),
              TextFormField(
                
                decoration: InputDecoration(suffixIcon: IconButton(onPressed: (){
                  Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => ScreenGooglemap()));}, icon: Icon(Icons.location_pin)),
                  border: OutlineInputBorder(),
                  hintText: " Enter Pickup Point",
                ),
              ),
              SizedBox(
                height: screensize.height * .03,
              ),
              TextFormField(
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                    onPressed: () {
                      Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => ScreenGooglemap()));
                    },
                    icon: Icon(Icons.location_pin)),
                border: OutlineInputBorder(),
                hintText: "Where to",
              )),
              
              SizedBox(height: screensize.height*.05,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: (){}, child: Text("Get Fare")),)
            ],
          ),
        ),
      ),
    );
  }
}
