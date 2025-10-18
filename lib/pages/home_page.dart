import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    List<String> displayExOh = ['','','','','','','','',''];
    bool ohTurn = true;
    int ohScore = 0;
    int exScore = 0;


 void _onTapped(int index){
    setState(() {
      if(ohTurn && displayExOh[index] ==''){
        displayExOh[index] ='o';
      }else if(!ohTurn && displayExOh[index] ==''){
        displayExOh[index] ='x';
      }
      ohTurn = !ohTurn; //toggle  //true/false
       _checkWinner();
    });
  }

  void _checkWinner(){
   if(
       displayExOh[0] == displayExOh[1] &&
       displayExOh[0] == displayExOh[2] &&
       displayExOh[0] != ''){
     _showDialog(displayExOh[0]);
   }

   if(
   displayExOh[3] == displayExOh[4] &&
       displayExOh[3] == displayExOh[5] &&
       displayExOh[3] != ''){
     _showDialog(displayExOh[3]);
   }

   if(
   displayExOh[6] == displayExOh[7] &&
       displayExOh[6] == displayExOh[8] &&
       displayExOh[6] != ''){
     _showDialog(displayExOh[6]);
   }
       //colum check
   if(
   displayExOh[0] == displayExOh[3] &&
       displayExOh[0] == displayExOh[6] &&
       displayExOh[0] != ''){
     _showDialog(displayExOh[0]);
   }

   if(
   displayExOh[1] == displayExOh[4] &&
       displayExOh[1] == displayExOh[7] &&
       displayExOh[1] != ''){
     _showDialog(displayExOh[1]);
   }
   if(
   displayExOh[2] == displayExOh[5] &&
       displayExOh[2] == displayExOh[8] &&
       displayExOh[2] != ''){
     _showDialog(displayExOh[2]);
   }
   if(
   displayExOh[0] == displayExOh[4] &&
       displayExOh[0] == displayExOh[8] &&
       displayExOh[0] != ''){
     _showDialog(displayExOh[0]);
   }
   if(
   displayExOh[2] == displayExOh[4] &&
       displayExOh[2] == displayExOh[6] &&
       displayExOh[2] != ''){
     _showDialog(displayExOh[0]);
   }
  }
    void _showDialog(String winner){
     showDialog(
       barrierDismissible: false,
         context: context,
         builder: (context) {
           return AlertDialog(
             backgroundColor: Colors.grey[800],
             title: Text('WINNER IS' + ' ' + winner,style: myNewFontWhite),
             actions: [
               ElevatedButton(
                 style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[800],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    )
           ),
                   onPressed: () {
                     clearBoard();
                     Navigator.pop(context);
                   },
                   child: Text('Play Again',style: myNewFontWhite,))
             ],
           );
         },
     );
     if(winner == 'o'){
         ohScore += 1;
     } else if(winner == 'x'){
         exScore += 1;
     }
    }

    void clearBoard(){
      setState(() {
        for(int i =0 ; i < 9; i++){
          displayExOh[i] ='';
        }
      });
    }

    var txStyle = TextStyle(
      color: Colors.white,
      fontSize: 22,
    );


   static var myNewFont = GoogleFonts.pressStart2p(
     textStyle: TextStyle(color: Colors.black,letterSpacing: 3),
   );
    static var myNewFontWhite = GoogleFonts.pressStart2p(
        textStyle: TextStyle(color: Colors.white,letterSpacing: 3,fontSize: 15),
    );






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      body: Column(
        children: [
          SizedBox(height: 95,),
          Expanded(
              child: Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text('Player O',style: myNewFontWhite,),
                        SizedBox(height: 5,),
                        Text(exScore.toString(),style: myNewFontWhite,),
                      ],
                    ),
                    SizedBox(width: 37,),
                    Column(
                      children: [
                        Text('Player X',style: myNewFontWhite,),
                        SizedBox(height: 5,),
                        Text(ohScore.toString(),style: myNewFontWhite,),
                      ],
                    )
                  ]
                ),
          )),
          Expanded(
            flex: 3,
            child: GridView.builder(
              itemCount: 9,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: (){
                      _onTapped(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                      ),
                    child: Center(
                    child: Text(displayExOh[index],style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize:  25,
                    ),),
                    ),
                    ),
                  );
                },),
          ),
          Expanded(
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Tic Tac Toe',style: myNewFontWhite,),
                    SizedBox(height: 10,),
                    Text('Created By Sagor',style: myNewFontWhite,),
                  ],
                ),
          ))
        ],
      ),

    );
  }
}
