import 'package:flutter/material.dart';

// void main() {
//   runApp(const MediaQuerySample());
// }
class signUpPage extends StatefulWidget{
  @override
  State<signUpPage> createState() => _signUpPageState();

}

class _signUpPageState extends State<signUpPage>{

  final TextEditingController usernameController= TextEditingController();
  final TextEditingController emailController= TextEditingController();
  final TextEditingController passwordController= TextEditingController();
  final GlobalKey<FormState> _formKey= GlobalKey<FormState>();

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Enter your details for signing up"),
          
              SizedBox(height:20),
          
              TextFormField(
                controller: usernameController,
                keyboardType: TextInputType.emailAddress,
                maxLength: 10,
                
                
                
                decoration:InputDecoration(
                  counterText: "",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.blue,
                      width: 2.0,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.red,
                      width: 2.0,
                    ),
                  ),
                  labelText: 'Enter a username',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    
                    borderSide: BorderSide(
                      color: const Color.fromARGB(115, 13, 3, 3),
                      width: 5.0,
                      
          
                      ),  
          
          
                  )
                ),
          
          
                
              ),
          
              SizedBox(height:20),
          
              TextFormField(
                validator: (value){
                  if(value==null || value.isEmpty){
                    return 'Please enter your email';
                  }
                  if(!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)){
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
                controller: passwordController,
                decoration:InputDecoration(
                  labelText: 'Enter a password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: const Color.fromARGB(115, 13, 3, 3),
                      width: 5.0,
                      
          
                      ),  
                      
          
          
                  )
                ),
              obscureText: true,
                ),
          
              ElevatedButton(
                onPressed:() {
              
                  if(_formKey.currentState!.validate()){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content:Text('Signing up'))
                    );
                  }
              
              },
            child:Text('Sign up'),
          
          
            )
          
          
                
              
            ],
          ),
        ),
      ),
    );
  }
  }


