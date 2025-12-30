import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_/application/bloc/auth_bloc_bloc.dart';
import 'package:flutter_test_/core/constants.dart';
import 'package:flutter_test_/presentation/Button_widget.dart';
import 'otp_verification_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthBlocState>(
      listener: (context, state) {
        state.whenOrNull(
          otpSent: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const OtpVerificationScreen(),
              ),
            );
          },
          failure: (msg) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(msg)));
          },
        );
      },
      child: SafeArea(
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kheight30,
                Center(
                  child: Container(
                    height: 150,
                    width: 150,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/images/log.png"))
                  ),
                  ),
                ),
                kheight30,
                const Text(
                  'Enter Phone Number',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                kheight,
                CupertinoTextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  padding: const EdgeInsets.all(14),
                  placeholder: 'Phone number',
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey),
                  ),
                ),
                kheight30,
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: BlocBuilder<AuthBloc, AuthBlocState>(
                    builder: (context, state) {
                      return Button_Widget(
                        title: state.maybeWhen(
                          loading: () => 'Please wait...',
                          orElse: () => 'Get OTP',
                        ),
                        onPressed: () {
                          context.read<AuthBloc>().add(
                                AuthBlocEvent.sendOtp(
                                  phone: phoneController.text,
                                ),
                              );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
