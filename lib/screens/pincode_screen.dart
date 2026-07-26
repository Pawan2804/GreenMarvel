import 'package:flutter/material.dart';
import '../services/pincode_service.dart';

class PincodeScreen extends StatefulWidget {
  const PincodeScreen({super.key});

  @override
  State<PincodeScreen> createState() => _PincodeScreenState();
}

class _PincodeScreenState extends State<PincodeScreen> {
  final TextEditingController _pincodeController = TextEditingController();

  String? _message;
  bool _isServiceable = false;

  void _checkPincode() {
    final pincode = _pincodeController.text.trim();

    if (pincode.length != 6) {
      setState(() {
        _isServiceable = false;
        _message = "Please enter a valid 6-digit PIN Code.";
      });
      return;
    }

    if (PincodeService.isServiceable(pincode)) {
      setState(() {
        _isServiceable = true;
        _message = "Bengaluru - $pincode";
      });
    } else {
      setState(() {
        _isServiceable = false;
        _message = "Sorry! We are not delivering to this PIN Code yet.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Check Delivery"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Enter your 6-digit PIN Code",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _pincodeController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter your 6-digit PIN Code",
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _checkPincode,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text("Check"),
              ),
            ),

            const SizedBox(height: 30),

            if (_message != null)
              Card(
                color: _isServiceable
                    ? Colors.green.shade50
                    : Colors.red.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _isServiceable
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "📍 Delivering to",
                              style: TextStyle(
                                color: Colors.green.shade800,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _message!,
                              style: const TextStyle(fontSize: 18),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              "✅ Next Day Delivery Available",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "🚚 Orders placed today will be delivered tomorrow.",
                            ),
                          ],
                        )
                      : Text(
                          _message!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}