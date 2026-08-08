import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../providers/session_provider.dart';

class LoginScreen extends StatefulWidget {
  final String from;

  const LoginScreen({
    super.key,
    required this.from,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController mobileController =
      TextEditingController();

  bool _isSendingOtp = false;

  @override
  void dispose() {
    mobileController.dispose();
    super.dispose();
  }

  Future<void> sendOtp() async {
    final mobileNumber = mobileController.text.trim();

    if (mobileNumber.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter a valid 10-digit mobile number.",
          ),
        ),
      );
      return;
    }

    setState(() {
      _isSendingOtp = true;
    });

    final phoneNumber = "+91$mobileNumber";

    final session = Provider.of<SessionProvider>(
      context,
      listen: false,
    );

    session.setMobileNumber(mobileNumber);

    try {
      if (kIsWeb) {
        // Firebase Phone Authentication for Chrome/Web.
        final confirmationResult =
            await FirebaseAuth.instance.signInWithPhoneNumber(
          phoneNumber,
        );

        // Keep the ConfirmationResult temporarily so that
        // the OTP screen can verify the entered code.
        FirebaseOtpData.confirmationResult = confirmationResult;

        if (!mounted) return;

        context.go(
          '/otp?from=${widget.from}',
        );
      } else {
        // Firebase Phone Authentication for Android/iOS.
        await FirebaseAuth.instance.verifyPhoneNumber(
          phoneNumber: phoneNumber,

          verificationCompleted:
              (PhoneAuthCredential credential) async {
            await FirebaseAuth.instance
                .signInWithCredential(credential);
          },

          verificationFailed:
              (FirebaseAuthException error) {
            if (!mounted) return;

            setState(() {
              _isSendingOtp = false;
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  error.message ??
                      "Unable to send OTP.",
                ),
              ),
            );
          },

          codeSent:
              (String verificationId, int? resendToken) {
            FirebaseOtpData.verificationId =
                verificationId;

            if (!mounted) return;

            context.go(
              '/otp?from=${widget.from}',
            );
          },

          codeAutoRetrievalTimeout:
              (String verificationId) {
            FirebaseOtpData.verificationId =
                verificationId;
          },
        );
      }
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      setState(() {
        _isSendingOtp = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.message ??
                "Firebase could not start phone verification.",
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isSendingOtp = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Unable to send OTP: $error",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        foregroundColor: AppColors.primaryGreen,
        title: const Text("Login"),
        actions: [
          IconButton(
            tooltip: "Home",
            icon: const Icon(Icons.home),
            onPressed: () {
              context.go('/');
            },
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              Center(
                child: Icon(
                  Icons.eco,
                  size: 70,
                  color: AppColors.primaryGreen,
                ),
              ),

              const SizedBox(height: 20),

              const Center(
                child: Text(
                  "Green Marvels",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryGreen,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Center(
                child: Text(
                  "Quality You Can Trust",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                "Mobile Number",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: mobileController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: InputDecoration(
                  prefixText: "+91 ",
                  hintText: "Enter your mobile number",
                  counterText: "",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.primaryGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                  ),
                  onPressed:
                      _isSendingOtp ? null : sendOtp,
                  child: _isSendingOtp
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child:
                              CircularProgressIndicator(
                            strokeWidth: 3,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          "Continue",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),

              const Spacer(),

              const Center(
                child: Text(
                  "By continuing, you agree to our\nTerms & Privacy Policy.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Temporary holder used between LoginScreen and OtpScreen.
// Later we can move this into a dedicated authentication service.
class FirebaseOtpData {
  static ConfirmationResult? confirmationResult;
  static String? verificationId;
}