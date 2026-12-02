import 'package:flutter/material.dart';
import 'login_page.dart';

class SignupPage extends StatefulWidget{
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hotel Reservation App", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF90C2E7),
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              elevation: 10,
              color: Color(0xFFCDD4DD),
              child: Padding(padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                            color: Colors.blueAccent,
                            shape: BoxShape.circle
                        ),
                        child: const Icon(
                          Icons.hotel,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Text("Welcome to Hotel Reservation App", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 25),
                      Card(
                        child: TextFormField(
                          controller: nameController,
                          decoration: InputDecoration(
                            labelText: "Name",
                            prefixIcon: const Icon(Icons.person_outline),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15)
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF0D47A1))
                            )
                          ),
                          validator: (value) => value!.isEmpty ? "Enter your name!" : null
                        ),
                      ),
                      const SizedBox(height: 15),
                      Card(
                        child: TextFormField(
                            controller: emailController,
                            decoration: InputDecoration(
                                labelText: "Email Address",
                                prefixIcon: const Icon(Icons.email_outlined),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15)
                                ),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: const BorderSide(color: Color(0xFF0D47A1))
                                )
                            ),
                            validator: (value) => value!.isEmpty ? "Enter your email!" : null
                        ),
                      ),
                      const SizedBox(height: 15),
                      Card(
                        child: TextFormField(
                            controller: passwordController,
                            decoration: InputDecoration(
                                labelText: "Password",
                                prefixIcon: const Icon(Icons.password_outlined),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15)
                                ),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: const BorderSide(color: Color(0xFF0D47A1))
                                )
                            ),
                            validator: (value) => value!.isEmpty ? "Enter your password!" : null
                        ),
                      ),
                      const SizedBox(height: 15),
                      Card(
                        child: TextFormField(
                            controller: confirmPasswordController,
                            decoration: InputDecoration(
                                labelText: "Confirm Password",
                                prefixIcon: const Icon(Icons.password_outlined),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15)
                                ),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: const BorderSide(color: Color(0xFF0D47A1))
                                )
                            ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter Password";
                            }
                            if (value != passwordController.text) {
                              return "Password Does Not Match";
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              backgroundColor: Colors.blue,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const LoginPage()),
                              );
                            }
                          },
                          child: const Text("Login", style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Have an account? Login"),
                      )

                    ],
                  ),
                ),
              )
          ),
        ),
      ),
    );
  }
}