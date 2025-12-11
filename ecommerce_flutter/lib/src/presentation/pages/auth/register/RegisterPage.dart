import 'package:ecommerce_flutter/src/presentation/pages/auth/register/cubit/register_cubit.dart';
import 'package:ecommerce_flutter/src/presentation/widgets/DefaultButtonField.dart';
import 'package:ecommerce_flutter/src/presentation/widgets/DefaultIconBack.dart';
import 'package:ecommerce_flutter/src/presentation/widgets/DefaultTextField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  RegisterCubit? _registerCubit;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _registerCubit?.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    _registerCubit = BlocProvider.of<RegisterCubit>(context, listen: false);
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              "assets/img/background3.jpg",
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              fit: BoxFit.cover,
              color: Color.fromRGBO(0, 0, 0, 0.7),
              colorBlendMode: BlendMode.darken,
            ),

            Container(
              width: MediaQuery.of(context).size.width * 0.85,
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.3),
                borderRadius: BorderRadius.all(Radius.circular(25)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Icon(Icons.person, color: Colors.white, size: 100),
                    Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerCubit?.firstNameStream,
                        builder: (context, snapshot) {
                          return DefaultTextField(
                            label: "First Name",
                            icon: Icons.person,
                            errorText: snapshot.error?.toString(),
                            onChanged: (text) {
                              _registerCubit?.changeFirstName(text);
                            },
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerCubit?.lastNameStream,
                        builder: (context, snapshot) {
                          return DefaultTextField(
                            label: "Last Name",
                            icon: Icons.person,
                            errorText: snapshot.error?.toString(),
                            onChanged: (text) {
                              _registerCubit?.changeLastName(text);
                            },
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerCubit?.emailStream,
                        builder: (context, snapShot) {
                          return DefaultTextField(
                            label: "Email",
                            icon: Icons.email,
                            errorText: snapShot.error?.toString(),
                            onChanged: (text) {
                              _registerCubit?.changeEmail(text);
                            },
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerCubit?.phoneStream,
                        builder: (context, snapShot) {
                          return DefaultTextField(
                            label: "Telephone",
                            icon: Icons.phone,
                            errorText: snapShot.error?.toString(),
                            onChanged: (text) {
                              _registerCubit?.changePhone(text);
                            },
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerCubit?.passwordStream,
                        builder: (context, snapShot) {
                          return DefaultTextField(
                            obsecureText: true,
                            label: "Password",
                            errorText: snapShot.error?.toString(),
                            icon: Icons.lock,
                            onChanged: (text) {
                              _registerCubit?.changePassword(text);
                            },
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerCubit?.confirmPasswordStream,
                        builder: (context, snapshot) {
                          return DefaultTextField(
                            obsecureText: true,
                            label: "Confirm Password",
                            errorText: snapshot.error?.toString(),
                            icon: Icons.lock_outline,
                            onChanged: (text) {
                              _registerCubit?.changeConfirmPassword(text);
                            },
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25, top: 15),
                      child: StreamBuilder(
                        stream: _registerCubit?.validateForm,
                        builder: (context, snapshot) {
                          return DefaultButtonField(
                            text: "Register",
                            color: snapshot.hasData
                                ? Colors.black
                                : Colors.grey,
                            onPressed: () {
                              if (snapshot.hasData) {
                                _registerCubit?.register();
                              } else {
                                Fluttertoast.showToast(
                                  msg: 'Register fail',
                                  toastLength: Toast.LENGTH_LONG,
                                );
                              }
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DefaultIconBack(left: 45, top: 150),
          ],
        ),
      ),
    );
  }
}
