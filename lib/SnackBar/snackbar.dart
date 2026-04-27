import 'package:flutter/material.dart';

class Snackkbar extends StatefulWidget {
  const Snackkbar({super.key});

  @override
  State<Snackkbar> createState() => _SnackkbarState();
}

class _SnackkbarState extends State<Snackkbar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text('SnackBar',style: TextStyle(color: Colors.purple,fontWeight: FontWeight.bold,fontSize: 25),),
        leading: Icon(Icons.menu),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: 
              Text('REGISTRATION SUCCESSFUL',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 4),
              behavior: SnackBarBehavior.floating,
              ));
            },
            child: Text('SUCCESS')),
            SizedBox(height: 30,),
            ElevatedButton(onPressed: (){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: 
              Text('REGISTRATION FAILED',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 4),
              behavior: SnackBarBehavior.floating,
              ));
            },
            child: Text('ERROR')),
             SizedBox(height: 30,),
            ElevatedButton(onPressed: (){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: 
              Text('FORM SUBMITTED SUCCESSFULLY',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 4),
              behavior: SnackBarBehavior.floating,
              action: SnackBarAction(label: 'UNDO', onPressed: (){}),
              ));
            },
            child: Text('SUBMIT')),
          ],
        ),
      ),
    );
  }
}