import 'package:flutter/material.dart';
import 'package:flutter_signin_button/flutter_signin_button.dart';


class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  final formkey = GlobalKey<FormState>();
  bool hide = true;
  bool ischecked = false;
  final RegExp emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  final RegExp passwordRegExp = RegExp(
    r'^(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$',
  );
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
                                "Welcome Back:",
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
                              return "Password is required to continue";
                            } else if (value.length < 8 ||
                                !passwordRegExp.hasMatch(value)) {
                              return "Password must be at least 8 characters.";
                            }
                            return null;
                          },
                          obscureText: hide,
                          maxLength: 8,
                          decoration: InputDecoration(
                            label: Text(
                              "Password",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 38, 38, 38),
                              ),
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
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              "Forget password ?",
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ),
                        CheckboxListTile(
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: Color(0xFF4169E1),
                          title: Text("Keep me signed in",style: TextStyle(color: const Color.fromARGB(255, 99, 101, 102)),),
                          value: ischecked,
                          onChanged: (value) {
                            setState(() {
                              ischecked = !ischecked;
                            });
                          },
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
                              "Sign in",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "OR",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 91, 91, 91),
                            fontSize: 18,
                          ),
                        ),
                        Container(
                    width: 320,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.black,
                    ),
                    child: SignInButton(Buttons.Google, onPressed: () {}),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        child: Text(
                          'New to healthy heart?',
                        ),
                      ),
                      Container(
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "Sign Up",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
                  ),
                    ],
                  ),
                      ],
                    ),
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("protected by")
                  ],)
                  // Card(
                  //   elevation: 6,
                  //   shape: RoundedRectangleBorder(
                  //     borderRadius: BorderRadius.circular(14),
                  //   ),
                  //   child: Column(
                  //     children: [
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
