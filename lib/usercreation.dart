import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:rgtechinterview/destination.dart';

class ScreenUserCreation extends StatefulWidget {
  const ScreenUserCreation({super.key});

  @override
  State<ScreenUserCreation> createState() => _ScreenUserCreationState();
}

class _ScreenUserCreationState extends State<ScreenUserCreation> {
  final namecontroller = TextEditingController();
  final emailcontroller = TextEditingController();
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
                "USER",
                style: TextStyle(
                    color: Colors.red,
                    fontSize: screensize.height * .05,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                "CREATION",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: screensize.height * .05,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: screensize.height * .05,
              ),
              TextField(
                controller: namecontroller,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Full Name",
                    prefixIcon: Icon(Icons.person)),
              ),
              SizedBox(
                height: screensize.height * .03,
              ),
              TextField(
                controller: emailcontroller,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Email",
                    prefixIcon: Icon(Icons.email)),
              ),
              SizedBox(
                height: screensize.height * .09,
              ),
              SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      onPressed: () {
                        if (namecontroller.text.isNotEmpty &&
                            emailcontroller.text.isNotEmpty) {
                          Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                  builder: (context) => ScreenHome()));
                        }
                        else {
                
                  final snackBar = SnackBar(
                    content: Center(child: Text("fill up required field")),
                    behavior: SnackBarBehavior.floating,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
                      },
                      child: Text("Submit")))
            ],
          ),
        ),
      ),
    );
  }
}
