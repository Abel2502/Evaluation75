import 'package:exam75/API/api/registrationApi.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class Registerr extends StatefulWidget {
  const Registerr({super.key});

  @override
  State<Registerr> createState() => _RegisterrState();
}

class _RegisterrState extends State<Registerr> {
  final formkey=GlobalKey<FormState>();
  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  TextEditingController phonecontroller=TextEditingController();
  TextEditingController addresscontroller=TextEditingController();
  TextEditingController namecontroller=TextEditingController();
  TextEditingController gendercontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    final regpro =Provider.of<RegProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text('REGISTRATION',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
        leading: Icon(Icons.menu),
        
      ),
      body: SingleChildScrollView(
        child: Form(
          key: formkey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("SIGN UP",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                SizedBox(height: 30,),
                buildtext(hintText: 'Name',
                controller: namecontroller,
                validator: (value) {
                  if(namecontroller.text.isEmpty){
                    return 'Please enter your name';
                  }
                  else{
                    return null;
                  }
                },
                ),
                SizedBox(height: 20,),
                buildtext(hintText: 'Gender',
                controller: gendercontroller,
                validator: (value) {
                  if(gendercontroller.text.isEmpty){
                    return 'Please enter your gender';
                  }
                  else{
                    return null;
                  }
                },
                ),
                SizedBox(height: 20,),
                buildtext(hintText: 'Phone Number',
                controller: phonecontroller,
                validator: (value){
                  if(phonecontroller.text.isEmpty){
                    return 'Please enter phone number';
                  }
                  else if(phonecontroller.text.contains(r'^[a-zA-Z\s]+$')){
                    return 'Please enter digits only';
                  }
                  else if(phonecontroller.text.length!=10){
                    return 'Please enter valid phone number';
                  }
                  else{
                    return null;
                  }
                }
                ),
                SizedBox(height: 20,),
                buildtext(hintText: 'Email',
                controller: emailcontroller,
                validator:(value){
                  if(emailcontroller.text.isEmpty){
                    return 'Please enter email';
                  }
                  else if(!emailcontroller.text.contains('@')){
                    return "Enter valid email id";
                  }
                  else{
                    return null;
                  }
                }
                ),
                SizedBox(height: 20,),
                buildtext(hintText: 'Address',
                controller: addresscontroller,
                validator: (value){
                  if(addresscontroller.text.isEmpty){
                    return 'Please enter phone number';
                  }
                  else{
                    return null;
                  }
                }
                ),
                SizedBox(height: 20,),
                buildtext(hintText: 'password',
                controller: passwordcontroller,
                validator: (value){
                  if(passwordcontroller.text.isEmpty){
                    return 'Please enter password';
                  }
                  else if(passwordcontroller.text.length<8){
                        return 'Password should contain minimum 8 characters';
                      }
                  else{
                    return null;
                  }
                }
                ),
                
                SizedBox(height: 40,),
                ElevatedButton(onPressed: (){
                  
                  if(formkey.currentState!.validate()){
                   FocusScope.of(context).unfocus();
        
                   regpro.registerdata(
                    name: namecontroller.text.trim(), 
                    gender: gendercontroller.text.trim(), 
                    phonenumber: phonecontroller.text.trim(), 
                    email: emailcontroller.text.trim(), 
                    address: addresscontroller.text.trim(), 
                    password: passwordcontroller.text.trim(), 
                    context: context);
                  }
                }, child: Text('Submit'))
            
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget buildtext({
    required String hintText,
    TextEditingController? controller,
    String? Function(String?)? validator,
  }){
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        
        hintText: hintText,
        fillColor: Colors.white38,
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
      ),
    );
  }
}