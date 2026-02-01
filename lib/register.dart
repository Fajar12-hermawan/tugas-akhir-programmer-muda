import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home.dart';

final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();
final TextEditingController usernameController = TextEditingController();

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool _isPassword = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            colors: [
              Colors.orange[900]!,
              Colors.orange[800]!,
              Colors.orange[400]!,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(top: 80, bottom: 30),
              child: Text(
                "Create Account",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            // SizedBox(height: 12,),
            SizedBox(
              width: 200,
              height: 200,
              child: Image.asset(
                "assets/images/mesin.png",
                fit: BoxFit.contain,
              ),
            ),
            Text(
              "Satu halaman hari ini, langkah besar esok hari.",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(40),
                  ),
                ),
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    SizedBox(height: 40),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(
                              255,
                              179,
                              119,
                              6,
                            ).withOpacity(0.25),
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 15),
                          Container(
                            margin: EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: Colors.grey[200]!),
                              ),
                            ),
                            child: TextField(
                              maxLines: 1,
                              controller: usernameController,
                              decoration: InputDecoration(
                                hintText: "username",
                                hintStyle: TextStyle(color: Colors.grey[500]),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            child: TextField(
                              maxLines: 1,
                              controller: emailController,
                              decoration: InputDecoration(
                                hintText: "email or phone number",
                                hintStyle: TextStyle(color: Colors.grey[500]),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                          SizedBox(height: 15),
                          Container(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: Colors.grey[200]!),
                              ),
                            ),
                            child: TextField(
                              obscureText: _isPassword,
                              maxLines: 1,
                              controller: passwordController,
                              textInputAction: TextInputAction.done,
                              decoration: InputDecoration(
                                hintText: "password",
                                hintStyle: TextStyle(color: Colors.grey[500]),
                                border: InputBorder.none,
                                isDense: true,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _isPassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.grey[800],
                                  ),
                                  onPressed: () => setState(() {
                                    _isPassword = !_isPassword;
                                  }),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      child: SizedBox(
                        width: 400,
                        child: ElevatedButton(
                          onPressed: () async {
                            try {
                              final result = await FirebaseAuth.instance
                                  .createUserWithEmailAndPassword(
                                    email: emailController.text.trim(),
                                    password: passwordController.text.trim(),
                                  );
                              await result.user!.updateDisplayName(
                                usernameController.text.trim(),
                              );
                              await result.user!.reload();
                            } on FirebaseAuthException catch (e) {
                              print(e.message);
                            }
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomePage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            "Register",
                            style: TextStyle(
                              color: Colors.grey[800],
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
