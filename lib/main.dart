import 'package:exam75/API/api/registrationApi.dart';
import 'package:exam75/API/registrationpage/registration.dart';
import 'package:exam75/SnackBar/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=>RegProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Snackkbar(),
      ),
    );
  }
}
