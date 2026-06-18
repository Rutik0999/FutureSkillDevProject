import 'dart:async';
import 'dart:math';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OtpVerificationPage extends StatefulWidget {
  const OtpVerificationPage({super.key});

  @override
  State<OtpVerificationPage> createState() =>
      _OtpVerificationPageState();
}

class _OtpVerificationPageState
    extends State<OtpVerificationPage> {

  final List<TextEditingController>
  controllers = List.generate(
    6,
        (index) => TextEditingController(),
  );

  int seconds = 60;

  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();

    seconds = 60;

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {

        if (seconds > 0) {
          setState(() {
            seconds--;
          });
        } else {
          timer.cancel();
        }
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();

    for (var controller
    in controllers) {
      controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final width =
        MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [

          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0F172A),
                  Color(0xFF1E293B),
                  Color(0xFF111827),
                ],
              ),
            ),
          ),

          const Positioned(
            top: -80,
            left: -80,
            child: AnimatedBlob(
              size: 250,
            ),
          ),

          const Positioned(
            bottom: -100,
            right: -100,
            child: AnimatedBlob(
              size: 300,
            ),
          ),

          Center(
            child: SingleChildScrollView(
              child: FadeInUp(
                child: Container(
                  width: width > 900
                      ? 550
                      : width * 0.95,
                  padding:
                  const EdgeInsets.all(
                    35,
                  ),
                  decoration:
                  BoxDecoration(
                    color: Colors.white
                        .withOpacity(0.08),
                    borderRadius:
                    BorderRadius.circular(
                      30,
                    ),
                    border: Border.all(
                      color: Colors.white
                          .withOpacity(0.1),
                    ),
                  ),
                  child: Column(
                    children: [

                      Container(
                        width: 90,
                        height: 90,
                        decoration:
                        BoxDecoration(
                          color:
                          const Color(
                            0xFFFF6B6B,
                          ),
                          borderRadius:
                          BorderRadius.circular(
                            25,
                          ),
                        ),
                        child:
                        const Icon(
                          Icons.verified_user,
                          color:
                          Colors.white,
                          size: 45,
                        ),
                      ),

                      const SizedBox(
                          height: 20),

                      Text(
                        "OTP Verification",
                        style:
                        GoogleFonts
                            .poppins(
                          fontSize: 30,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                          height: 10),

                      Text(
                        "Enter the 6-digit OTP sent to your email",
                        textAlign:
                        TextAlign.center,
                        style:
                        GoogleFonts
                            .poppins(
                          color:
                          Colors.white70,
                        ),
                      ),

                      const SizedBox(
                          height: 40),

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.center,
                        children:
                        List.generate(
                          6,
                              (index) =>
                              _otpBox(
                                controllers[
                                index],
                                index,
                              ),
                        ),
                      ),

                      const SizedBox(
                          height: 25),

                      Text(
                        "00:$seconds",
                        style:
                        GoogleFonts
                            .poppins(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                          height: 15),

                      TextButton(
                        onPressed:
                        seconds == 0
                            ? () {
                          startTimer();

                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            const SnackBar(
                              content:
                              Text(
                                "OTP Resent Successfully",
                              ),
                            ),
                          );
                        }
                            : null,
                        child: const Text(
                          "Resend OTP",
                        ),
                      ),

                      const SizedBox(
                          height: 25),

                      SizedBox(
                        width:
                        double.infinity,
                        height: 55,
                        child:
                        ElevatedButton(
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            const Color(
                              0xFFFF6B6B,
                            ),
                          ),
                          onPressed:
                              () {

                            String otp =
                            controllers
                                .map(
                                  (
                                  e,
                                  ) =>
                              e.text,
                            )
                                .join();

                            if (otp.length !=
                                6) {

                              ScaffoldMessenger.of(
                                  context)
                                  .showSnackBar(
                                const SnackBar(
                                  content:
                                  Text(
                                    "Enter valid OTP",
                                  ),
                                ),
                              );

                              return;
                            }

                            ScaffoldMessenger.of(
                                context)
                                .showSnackBar(
                              const SnackBar(
                                content:
                                Text(
                                  "OTP Verified Successfully",
                                ),
                              ),
                            );

                            // Navigate to Reset Password Page
                          },
                          child:
                          const Text(
                            "VERIFY OTP",
                            style:
                            TextStyle(
                              color:
                              Colors.white,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _otpBox(
      TextEditingController controller,
      int index,
      ) {
    return Container(
      width: 50,
      margin:
      const EdgeInsets.symmetric(
        horizontal: 5,
      ),
      child: TextField(
        controller: controller,
        textAlign:
        TextAlign.center,
        keyboardType:
        TextInputType.number,
        maxLength: 1,
        decoration:
        const InputDecoration(
          counterText: "",
          border:
          OutlineInputBorder(),
        ),
        onChanged: (value) {

          if (value.isNotEmpty &&
              index < 5) {
            FocusScope.of(context)
                .nextFocus();
          }

          if (value.isEmpty &&
              index > 0) {
            FocusScope.of(context)
                .previousFocus();
          }
        },
      ),
    );
  }
}

class AnimatedBlob
    extends StatefulWidget {

  final double size;

  const AnimatedBlob({
    super.key,
    required this.size,
  });

  @override
  State<AnimatedBlob> createState() =>
      _AnimatedBlobState();
}

class _AnimatedBlobState
    extends State<AnimatedBlob>
    with
        SingleTickerProviderStateMixin {

  late AnimationController
  controller;

  @override
  void initState() {
    super.initState();

    controller =
    AnimationController(
      vsync: this,
      duration:
      const Duration(
        seconds: 8,
      ),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {

    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {

        return Transform.rotate(
          angle:
          controller.value * pi,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration:
            BoxDecoration(
              shape:
              BoxShape.circle,
              gradient:
              LinearGradient(
                colors: [
                  const Color(
                    0xFFFF6B6B,
                  ).withOpacity(0.3),
                  Colors.blue
                      .withOpacity(0.2),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}