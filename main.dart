import 'package:flutter/material.dart';


/*the purpose of this syntax is to import the flutter material design library widgets
tools for building the material design UI (google design system)

import -dart keyword to include external libraries

package flutter - refers to the material package that comes with flutter

This is Essential for building flutter apps w/ a standard UI
**/

void main(){ // Entry point of a flutter app
  runApp( const MyApp()); // runApp() that initialize the app and attached the root widget (MyApp) to the screen,
  // create as instance of the MyApp widget, that marked cont for compile-time (immutable)
}

class MyApp extends StatelessWidget {
  //MyApp is a custom class that extends StatelessWidget
  //StatelessWidget - a base class for widgets that do not hold mutable state
  const MyApp({super.key});//constructor

@override
  Widget build(BuildContext context) {
  return MaterialApp( //app structure - details
    title: 'Hello Flutter',
    theme: ThemeData(// primary color palette
      primarySwatch: Colors.red,
    ),
    home: const MyHomePage(),//intial screen
  );


  }

}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
  return Scaffold(// context ,text ,images, etc.
    appBar: AppBar(
      title: const Text('Hello Flutter App'),
    ),
    body:  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('A-Quiet-Place-Part-II.jpg',
          width: 550,
          height: 350
          ),
          const SizedBox(height: 5),
          const Text(
            'A Quiet Place II',
            style: TextStyle(fontSize: 34)
          ),
          const SizedBox(height: 20,width: 30,),

          const Text(
              'A Quiet Place II is the sequel to the 2018 film, continuing the story of the Abbott family as they navigagte a post-apocalyptic world filled with blind aliens that hunt by sound. Evelyn Abbott now a single mother, struggles to protect her children, including her deaf daughter Regan, who seeks to connect with other survivors using a radio device. The film explores their journey of survival and challenges they face as they encounter new threats and allies',
              style: TextStyle(fontSize: 24,)
          ),
        ],
      )
    ),
  );
  }
}