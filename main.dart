import 'package:flutter/material.dart';


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'arabtype',
        textTheme: TextTheme(
          titleLarge: TextStyle(fontSize: 50),
          bodyMedium: TextStyle(fontSize: 48),
        ),
      ),
      home: SobhaApp(),
    );
  }
}

class SobhaApp extends StatefulWidget {
  @override
  _SobhaAppState createState() => _SobhaAppState();
}

class _SobhaAppState extends State<SobhaApp> {
  String currentDhikr = '';
  int counter = 0;
  int counter1 = 0;
  int counter2 = 0;
  int counter3 = 0;

  void press1() {
    setState(() {
      currentDhikr = 'سبحان الله';
      counter1++;
      counter = counter1;
    });
  }

  void press2() {
    setState(() {
      currentDhikr = 'الحمدلله';
      counter2++;
      counter = counter2;
    });
  }

  void press3() {
    setState(() {
      currentDhikr = 'الله أكبر';
     counter3++;
      counter = counter3;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('سبحة إلكترونيه'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            currentDhikr,
          ),
          SizedBox(height:20),
          Text(
            '$counter',
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: press1, style:ElevatedButton.styleFrom(minimumSize: Size(10, 60)),
                child: Text('سبحان الله'),
              ),
              ElevatedButton(
                onPressed: press2,style:ElevatedButton.styleFrom(minimumSize: Size(10, 60)),
                child: Text('الحمد لله'),
              ),
              ElevatedButton(
                onPressed: press3,style:ElevatedButton.styleFrom(minimumSize: Size(10, 60)),
                child: Text('الله أكبر'),
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

