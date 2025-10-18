import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tic_tac_toe_flutter_game/pages/home_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static var myNewFontWhite = GoogleFonts.pressStart2p(
    textStyle: TextStyle(color: Colors.white,letterSpacing: 3,fontSize: 25),
  );
  static var myNewFont = GoogleFonts.pressStart2p(
    textStyle: TextStyle(color: Colors.black,letterSpacing: 3,fontSize: 20),
  );


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            //game name
            Text('TIC TAC TOE',style: myNewFontWhite,),
            //logo
            SizedBox(
              height: 200,
                child: Image.asset('asset/game.png',color: Colors.grey,)),
            //created by
            Text('CREATED BY SAGOR',style: myNewFontWhite,),
             // SizedBox(height: 200,),
            //button
            Padding(
              padding: const EdgeInsets.only(left: 25,right: 25,),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(),));
                },
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  width: double.infinity,
                  child: Center(
                    child: Text('Play Game',style: myNewFont,) ,
                  ),
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }
}
