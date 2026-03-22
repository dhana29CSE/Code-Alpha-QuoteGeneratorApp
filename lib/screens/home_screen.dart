import 'package:flutter/material.dart';
import 'package:flutter_application_2/model/quote_model.dart';
import 'package:share_plus/share_plus.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Quote> quotes = [
  Quote(
    text: "Don't let what you cannot do interfere with what you can do.", 
    author: "- John Wooden" ,
    catagory: "Motivation"
    ),
    Quote(
    text: "A person who never made a mistake never tried anything new.", 
    author: "- Albert Einstein" ,
    catagory: "Motivation"
    ),
    Quote(
    text: "Do the best you can until you know better. Then when you know better, do better.", 
    author: "- Maya Angelou" ,
    catagory: "Life"
    ),
    Quote(
    text: "If there is no struggle, there is no progress.", 
    author: "- Frederick Douglass" ,
    catagory: "Life"
    ),
    Quote(
    text: "Permit yourself to change your mind when something is no longer working for you.", 
    author: "- Nedra Glover Tawwab" ,
    catagory: "Life"
    ),
    Quote(
    text: "Every strike brings me closer to the next home run.", 
    author: "- Babe Ruth",
    catagory: "Success" 
    ),
    Quote(
    text: "Accept responsibility for your life. Know that it is you who will get you where you want to go, no one else.", 
    author: "-  Les Brown" ,
    catagory: "success"
    ),
];

    int index = 0;
    void showQuote(){
      setState(() {
        index = (index+1)%quotes.length;
      });
    }

    void shareQuote(){
      Share.share('"${quotes[index].text}"\n\n- ${quotes[index].author}');
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 45, 115),
        title: Text("Motivational Quotes",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              Colors.pinkAccent,
              Colors.pink
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight
            ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.self_improvement,size: 40,),
                    SizedBox(width: 5,),
                    Text("Read Quotes and Motivate your Self",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                  ],
                ),
                SizedBox(height: 60,),

                Container(
                  padding: EdgeInsets.all(20),
                  height: 250,
                  width: 300,
                  decoration: BoxDecoration(
                    color:Colors.pinkAccent,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black54,
                        offset: Offset(0.0, 5.0),
                        blurRadius: 15.0,
                        spreadRadius: 1.0
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(quotes[index].text, style: TextStyle(color: Colors.white,fontSize: 19,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
                      SizedBox(height: 10,),
                      Text(quotes[index].author, style: TextStyle(color: Colors.white,fontSize: 16,fontStyle: FontStyle.italic),textAlign: TextAlign.center,),
                      SizedBox(
                        height: 20,
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 5
                        ),
                        onPressed: showQuote, 
                        child: Text("New Quote",style: TextStyle(color: Colors.pink),)
                        ),
                    ],
                  ),
                ),
              ],
            ),
            ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: shareQuote,
            child: Icon(Icons.share, color: Colors.pink,),
            ),
        ],
      ),
    );
  }
}