import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_/application/bloc/auth_bloc_bloc.dart';
import 'package:flutter_test_/core/colors.dart';
import 'package:flutter_test_/core/constants.dart';
import 'package:flutter_test_/presentation/Button_widget.dart';
import 'package:flutter_test_/presentation/Search&sorting/search_screen.dart';
import 'package:flutter_test_/presentation/otp_container_widget.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthBlocState>(
      listener: (context, state) {
        state.whenOrNull(
          success: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Login Success')),
            );
            Navigator.pushReplacement(context,MaterialPageRoute(
              builder: (context)=>SearchScreen()));
          },
          failure: (msg) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("Login Failed")));
          },
        );
      },
      child: SafeArea(
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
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
                const Text('OTP Verification'),
                kheight,
                const Text('Enter the verification code'),
                kheight,
                SizedBox(
                  height: 60,
                  child: Otp_Container_Widget(),
                ),
                kheight30,
               SizedBox(
  width: double.infinity,
  height: 50,
  child: BlocBuilder<AuthBloc, AuthBlocState>(
    builder: (context, state) {
      if (state.maybeWhen(loading: () => true, orElse: () => false)) {
        return Container(
          decoration: BoxDecoration(
            color: kblack,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              color: kwite,
              strokeWidth: 2,
            ),
          ),
        );
      }

      return Button_Widget(
        title: 'Verify',
        onPressed: () {
          context.read<AuthBloc>().add(
                const AuthBlocEvent.verifyOtp(
                  otp: '123456', 
                ),
              );
        },
      );
    },
  ),
)

              ],
            ),
          ),
        ),
      ),
    );
  }
}
