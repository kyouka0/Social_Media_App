import 'package:flutter/material.dart';
import 'package:flutter_application_12/providers/auth_provider.dart';
import 'package:flutter_application_12/screens/login_page.dart';
import 'package:flutter_application_12/widgets/auth_custom.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController email = TextEditingController();
    final TextEditingController password = TextEditingController();
    final TextEditingController Username = TextEditingController();
    final TextEditingController conpass = TextEditingController();
    GlobalKey<FormState> globalKey = GlobalKey<FormState>();
    return Scaffold(
      body: Center(
        child: Form(
          key: globalKey,
          child: Column(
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

                  Padding(
                padding: const EdgeInsets.all(15.0),
                child: AuthCustom(
                  controllerr: conpass,
                  name: "Con Passowrd",
                  Iconn: Icons.password,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter ur Passowrd !!!!!!!!!!!!!!!!!!!!!!!!!!!!";
                    }
                    return null;
                  },
                ),
              ),


                  Padding(
                padding: const EdgeInsets.all(15.0),
                child: AuthCustom(
                  controllerr: Username,
                  name: "Username",
                  Iconn: Icons.person,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter ur Passowrd !!!!!!!!!!!!!!!!!!!!!!!!!!!!";
                    }
                    return null;
                  },
                ),
              ),

              Consumer<AuthProvider>(
                builder: (context, provider, child) {
                  return ElevatedButton(
                    onPressed: () async {
                      if (globalKey.currentState!.validate()) {
                       await provider.SignUp(email: email.text, password: password.text, conpassword: conpass.text, username: Username.text);
                        if (provider.acc?.status == true) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => LoginPage()),
                          );
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(provider.acc?.message ?? "")),
                        );
                      }
                    },
                    child: Text("SignUp"),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
