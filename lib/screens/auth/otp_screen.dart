import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../core/app_controller.dart';
import '../../core/navigation_service.dart';
import '../../providers/customer_provider.dart';
import '../../providers/session_provider.dart';

class OtpScreen extends StatefulWidget {
  final String from;

  const OtpScreen({
    super.key,
    required this.from,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController =
      TextEditingController();

  bool _isVerifying = false;

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  //----------------------------------------------------------
  // Verify OTP
  //----------------------------------------------------------

  Future<void> verifyOtp() async {
    if (otpController.text.trim().length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter a valid 6-digit OTP.",
          ),
        ),
      );
      return;
    }

    setState(() {
      _isVerifying = true;
    });

    final sessionProvider =
        Provider.of<SessionProvider>(
      context,
      listen: false,
    );

    final customerProvider =
        Provider.of<CustomerProvider>(
      context,
      listen: false,
    );

    await sessionProvider.markLoggedIn();

    final destination =
        await AppController.afterOtp(
      customerProvider: customerProvider,
      requestedRoute: widget.from,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "OTP Verified Successfully",
        ),
      ),
    );

    switch (destination) {
      case AppDestination.login:
        context.go(
          NavigationService.login,
        );
        break;

      case AppDestination.profile:
        context.go(
          "${NavigationService.profile}?from=${widget.from}",
        );
        break;

      case AppDestination.home:
        context.go(
          NavigationService.home,
        );
        break;

      case AppDestination.checkout:
        context.go(
          NavigationService.checkout,
        );
        break;

      case AppDestination.account:
        context.go(
          NavigationService.account,
        );
        break;

      case AppDestination.payment:
        context.go(
          NavigationService.payment,
        );
        break;

      case AppDestination.orders:
        context.go(
          NavigationService.myOrders,
        );
        break;
    }
  }

  //----------------------------------------------------------
  // UI
  //----------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        foregroundColor: AppColors.primaryGreen,
        title: const Text(
          "OTP Verification",
        ),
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
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              const Center(
                child: Icon(
                  Icons.sms_outlined,
                  size: 70,
                  color: AppColors.primaryGreen,
                ),
              ),

              const SizedBox(height: 20),

              const Center(
                child: Text(
                  "Verify OTP",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight:
                        FontWeight.bold,
                    color:
                        AppColors.primaryGreen,
                  ),
                ),
              ),              const SizedBox(height: 10),

              const Center(
                child: Text(
                  "Enter the 6-digit OTP sent to your mobile number.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 15,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  letterSpacing: 8,
                  fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  hintText: "------",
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
                  onPressed: _isVerifying
                      ? null
                      : verifyOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.primaryGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                  ),
                  child: _isVerifying
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child:
                              CircularProgressIndicator(
                            strokeWidth: 3,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          "Verify OTP",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: TextButton(
                  onPressed: _isVerifying
                      ? null
                      : () {
                          ScaffoldMessenger.of(
                                  context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                "OTP resent successfully.",
                              ),
                            ),
                          );
                        },
                  child: const Text(
                    "Resend OTP",
                    style: TextStyle(
                      color:
                          AppColors.primaryGreen,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              const Center(
                child: Text(
                  "Didn't receive the OTP?\nTap 'Resend OTP' after a few seconds.",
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