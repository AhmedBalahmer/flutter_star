import 'package:flutter/material.dart';
import 'package:flutter_star/secrens/bottom_naav.dart';
//import 'package:flutter_star/secrens/home.dart';

class SuccessfulPage extends StatelessWidget {
  const SuccessfulPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea( 
          child: Center(
            child: Container(
              height: 150,
              width: 300,
               decoration: BoxDecoration(

               color: Color(0xFF1F155E),
               borderRadius: BorderRadius.circular(10),
                ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('تم تسجيل الدخول ',
                  style:TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold
                  ) 
                  ,
                  ),
                  SizedBox(height: 17,),
                   ElevatedButton(
                      onPressed: () {
                        Navigator.push(context,
                        MaterialPageRoute(builder: (_)=>const BottomNav(),)
                        );
                      },
                      style: ElevatedButton.styleFrom(
                       backgroundColor: Colors.amber,       
                       foregroundColor: Colors.white,     
                       padding: EdgeInsets.symmetric(
                       horizontal: 80,
                        vertical: 15,
                        ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                              ),
                           elevation: 5,       
                         ),
                      child: Text('دخول' ,style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold

                      ),),
                    ),
                ],
              ),
            ),
          ),
        ),
    );
  }
}