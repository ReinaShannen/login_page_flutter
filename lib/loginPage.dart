import 'package:flutter/material.dart';

// void main() {
//   runApp(const MediaQuerySample());
// }
class loginPage extends StatefulWidget{
  @override
  State<loginPage> createState() => _loginPageState();

}

class _loginPageState extends State<loginPage>{

  final TextEditingController usernameController= TextEditingController();
  final TextEditingController passwordController= TextEditingController();



  @override
void dispose() {
  usernameController.dispose();
  passwordController.dispose(); 
  super.dispose();
}

  @override
  Widget build (BuildContext context){
    return Scaffold(
      body: Center(
        child: Form(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20,),
          
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                  
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
          
              Text('Login Page', style: TextStyle(fontSize: 24),),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: () {
                  if(passwordController.text.length <6){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content:Text('Password must be at least 6 characters long'))
                    );
                  }
                  if(usernameController.text.isEmpty){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content:Text("username cannot be empty"))
                    );
          
                  }
                  
                 
          
                },
                child: Text("Login"),
              )
          
            ],
          ),
        ),
      )
    );
  }
}