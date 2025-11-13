import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final formkey = GlobalKey<FormState>();
  final nameRegex = RegExp(
    r"^[a-zA-Z\u0600-\u06FF]{2,}(?: [a-zA-Z\u0600-\u06FF]{2,})?$",
  );
  final RegExp emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  final RegExp passwordRegExp = RegExp(
    r'^(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$',
  );
  // final RegExp passwordRegExp = RegExp(r'^.{8,}$');
  final syrianPhoneRegex = RegExp(r"^(?:\+963|0)9\d{8}$");
  bool hide = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(251, 255, 255, 255),
      body: Form(
        key: formkey,
        child: SingleChildScrollView(
          child: SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Color(0xFF4169E1),
                      //  gradient:
                      // LinearGradient(
                      //   colors: [
                      //     Color(0xFF4169E1),
                      //     Color(0xFF000080),
                      //   ],
                      //   begin: Alignment.topRight,
                      //   end: Alignment.bottomLeft,
                      // ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.favorite_border,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                  Text(
                    "Healthy heart",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.w400,
                      fontSize: 30,
                    ),
                  ),
                  Text(
                    "Because every heartbeat means life",
                    style: TextStyle(fontSize: 18),
                  ),
                  Container(
                    width: 370,
                    height: 550,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey.shade200, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 7,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Row(
                            children: [
                              Text(
                                "Welcome:",
                                style: TextStyle(
                                  color: const Color.fromARGB(255, 38, 38, 38),
                                  fontSize: 25,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your full name,Full name is required to continue";
                            } else if (!nameRegex.hasMatch(value.trim())) {
                              return "Name must contain at least two letters";
                            }
                            return null;
                          },
                          keyboardType: TextInputType.name,
                          decoration: InputDecoration(
                            label: Text(
                              "Full name",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 38, 38, 38),
                              ),
                            ),
                            prefixIcon: Icon(
                              Icons.person,
                              color: const Color.fromARGB(255, 80, 79, 79),
                            ),
                            filled: true,
                            fillColor: const Color.fromARGB(255, 237, 236, 236),
                            constraints: BoxConstraints(
                              maxHeight: 70,
                              maxWidth: 320,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                width: 0,
                                color: const Color.fromARGB(255, 237, 236, 236),
                              ),
                            ),
                          ),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Email is required to continue";
                            } else if (!emailRegExp.hasMatch(value)) {
                              return "Email must be in the format: example@gmail.com";
                            }
                            return null;
                          },
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            label: Text(
                              "Email",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 38, 38, 38),
                              ),
                            ),
                            hint: Text("example@exmail.com"),
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color: const Color.fromARGB(255, 80, 79, 79),
                            ),
                            filled: true,
                            fillColor: const Color.fromARGB(255, 237, 236, 236),
                            constraints: BoxConstraints(
                              maxHeight: 70,
                              maxWidth: 320,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                width: 0,
                                color: const Color.fromARGB(255, 237, 236, 236),
                              ),
                            ),
                          ),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Phone number is required to continue";
                            } else if (!syrianPhoneRegex.hasMatch(value.trim())) {
                              return "phone number that starts with 09xxxxxxxx  or +9639xxxxxxxx";
                            }
                            return null;
                          },
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            label: Text(
                              "Phone",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 38, 38, 38),
                              ),
                            ),
                            prefixIcon: Icon(
                              Icons.phone,
                              color: const Color.fromARGB(255, 80, 79, 79),
                            ),
                            filled: true,
                            fillColor: const Color.fromARGB(255, 237, 236, 236),
                            constraints: BoxConstraints(
                              maxHeight: 70,
                              maxWidth: 320,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                width: 0,
                                color: const Color.fromARGB(255, 237, 236, 236),
                              ),
                            ),
                          ),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Password is required to continue";
                            } else if (!passwordRegExp.hasMatch(value)) {
                              return "must  contain at least  .";
                            }
                            return null;
                          },
                          obscureText: hide,
                          maxLength: 12,
                          decoration: InputDecoration(
                            label: Text(
                              "Password",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 38, 38, 38),
                              ),
                            ),
                            helper: Text(
                              "password must be at least 8 characters.",
                              style: TextStyle(fontSize: 10),
                            ),
                            prefixIcon: Icon(
                              Icons.lock,
                              color: const Color.fromARGB(255, 80, 79, 79),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  hide = !hide;
                                });
                              },
                              icon: Icon(
                                hide
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility,
                                color: const Color.fromARGB(255, 80, 79, 79),
                              ),
                            ),
                            filled: true,
                            fillColor: const Color.fromARGB(255, 237, 236, 236),
                            constraints: BoxConstraints(
                              maxHeight: 70,
                              maxWidth: 320,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                width: 0,
                                color: const Color.fromARGB(255, 237, 236, 236),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 320,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Color(0xFF4169E1),
                          ),
                          child: MaterialButton(
                            onPressed: () {
                              if (formkey.currentState!.validate()) {
                                formkey.currentState!.save();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("welcome")),
                                );
                              }
                            },
                            child: Text(
                              "Create account",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: TextStyle(color: Colors.black),
                            children: [
                              TextSpan(text: 'By signing up, you agree to our '),
                              TextSpan(
                                text: 'Terms of Service',
                                style: TextStyle(color: Colors.blue),
                                recognizer: TapGestureRecognizer()..onTap = () {},
                              ),
                              TextSpan(text: ' and '),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: TextStyle(color: Colors.blue),
                                recognizer: TapGestureRecognizer()..onTap = () {},
                              ),
                              TextSpan(text: '.'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
