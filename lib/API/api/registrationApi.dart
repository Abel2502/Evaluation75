import 'dart:convert';

import 'package:exam75/API/homepage/home.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;

class RegProvider extends ChangeNotifier{
  bool _isloading=false;
  bool  get isloading=>_isloading;

  Future <void>registerdata({
    required String name,
    required String gender,
    required String phonenumber,
    required String email,
    required String address,
    required String password,
    required BuildContext context,
  })async{
    const url='https://srishticampus.tech/bloodconnect/viavita_api/customer_reg.php';
    _isloading=true;
    notifyListeners();

    try{
      var request=http.MultipartRequest('POST',Uri.parse(url));
      request.fields.addAll({
        'name':name,
        'gender':gender,
        'phone_number':phonenumber,
        'email':email,
        'address':address,
        'password':password
      });
      var response=await request.send();
      var responsebody=await response.stream.bytesToString();
      var jsondata=json.decode(responsebody);
      _isloading=false;
      notifyListeners();

      if(response.statusCode==200){
        if(jsondata['success']==true){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration Successful')));
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Homee()));
        }
        else{
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration Failed')));
        }
      }
    }
    catch(error){
      print(error);
    }
  }
}