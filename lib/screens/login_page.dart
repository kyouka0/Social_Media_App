import 'package:flutter/material.dart';
import 'package:flutter_application_12/providers/auth_provider.dart';
import 'package:flutter_application_12/screens/home.dart';
import 'package:flutter_application_12/screens/signup_page.dart';
import 'package:flutter_application_12/widgets/auth_custom.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController email = TextEditingController();
    final TextEditingController password = TextEditingController();
    final globalKey = GlobalKey<FormState>();
    final Provider = context.read<AuthProvider>();
    return Scaffold(
      body: Center(
        child: Card(
          elevation: 5,
          child: Form(
            key: globalKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: AuthCustom(
                    controllerr: email,
                    name: "Email",
                    Iconn: Icons.email,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter ur email !!!!!!!!!!!!!!!!!!!!!!!!!!!!";
                      }
                      return null;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: AuthCustom(
                    controllerr: password,
                    name: "Passowrd",
                    Iconn: Icons.password,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter ur Passowrd !!!!!!!!!!!!!!!!!!!!!!!!!!!!";
                      }
                      return null;
                    },
                  ),
                ),
          
              ElevatedButton(
                      onPressed: () async {
                        if (globalKey.currentState!.validate()) {
                          await Provider.SignIn(
                            email: email.text,
                            password: password.text,
                          );
                          if (Provider.acc?.status == true) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomePage(userId: context.read<AuthProvider>().acc!.id),
                              ),
                            );
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(Provider.acc?.message ?? "")),
                          );
                        }
                      },
                      child: Text("LogIn"),
                    ),
                  
                
                SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupPage()),
                    );
                  },
                  child: Text("SignUp"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
