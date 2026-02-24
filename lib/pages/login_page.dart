import 'package:dayschallenge/utils/routes.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool changebutton=false;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              "assets/images/login_image.png",
              fit: BoxFit.cover,
              height: 300,
            ),
            SizedBox(height: 20.0,),//perticular sized black box, ex-20px
            Text(
              "welcome $name",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),
            SizedBox(height: 20.0,),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0,horizontal: 32.0),
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Enter username",
                      labelText: "Username",
                    ),
                  ),
                  TextFormField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Enter Password",
                      labelText: "Password",
                    ),
                    onChanged: (value){
                      name=value;
                      setState(() {});
                    },
                  ),
                  SizedBox(height: 40.0,),
                  InkWell(
                    onTap: () async {
                      setState(() {
                        changebutton=true;
                      });

                      await Future.delayed(Duration(seconds: 1));
                      Navigator.pushNamed(context, MyRoutes.homeRoute);

                    },
                    child: AnimatedContainer(
                      duration: Duration(seconds: 1),
                      decoration: BoxDecoration(
                        // shape: changebutton?BoxShape.circle:BoxShape.rectangle,
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(changebutton?50:8)
                      ),
                      height: 50,
                      width: changebutton? 50 : 150,
                      alignment: Alignment.center,
                      child: changebutton ? Icon(Icons.done,color:Colors.white,) : Text("login",style: TextStyle(color: Colors.white, fontWeight:
                      FontWeight.bold,fontSize: 18,),),
                    ),
                  ),

                  // ElevatedButton(onPressed:(){Navigator.pushNamed(context, MyRoutes.homeRoute);},
                  //   child: Text("Login"),style: TextButton.styleFrom(minimumSize: Size(150, 30)),)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
