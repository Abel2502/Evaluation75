import 'package:exam75/SnackBar/snackbar.dart';
import 'package:flutter/material.dart';

class Homee extends StatefulWidget {
  const Homee({super.key});

  @override
  State<Homee> createState() => _HomeeState();
}

class _HomeeState extends State<Homee> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text('HOME PAGE',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
      ),
      body: Center(
        child: InkWell
        
        (
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Snackkbar()));
          },
          child: Text('WELCOME HOME!',style: TextStyle(fontSize: 25,color: Colors.purple),)),
      ),
    );
  }
}