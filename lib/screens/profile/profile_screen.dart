import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../models/customer.dart';
import '../../providers/customer_provider.dart';
import '../../providers/session_provider.dart';

class ProfileScreen extends StatefulWidget {
  final String from;

  const ProfileScreen({
    super.key,
    required this.from,
  });

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController dobController =
      TextEditingController();

  final TextEditingController
      anniversaryController =
      TextEditingController();

  String? selectedGender;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      loadExistingCustomer();
    });
  }

  void loadExistingCustomer() {
    final customerProvider =
        Provider.of<CustomerProvider>(
      context,
      listen: false,
    );

    if (!customerProvider.hasCustomer) {
      return;
    }

    final customer =
        customerProvider.customer!;

    nameController.text =
        customer.fullName;

    selectedGender =
        customer.gender.isEmpty
            ? null
            : customer.gender;

    dobController.text =
        customer.dateOfBirth;

    anniversaryController.text =
        customer.anniversary;

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    dobController.dispose();
    anniversaryController.dispose();
    super.dispose();
  }

  Future<void> pickDate(
    TextEditingController controller,
  ) async {
    final DateTime? date =
        await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (date == null) return;

    controller.text =
        "${date.day}/${date.month}/${date.year}";
  }

  Future<void> saveProfile() async {
    final customerProvider =
        Provider.of<CustomerProvider>(
      context,
      listen: false,
    );

    final sessionProvider =
        Provider.of<SessionProvider>(
      context,
      listen: false,
    );

    final customer = Customer(
      fullName:
          nameController.text.trim(),
      mobileNumber:
          sessionProvider.mobileNumber,
      gender: selectedGender ?? "",
      dateOfBirth:
          dobController.text.trim(),
      anniversary:
          anniversaryController.text.trim(),

      addressType: "",
      houseNo: "",
      apartment: "",
      street: "",
      area: "",
      landmark: "",
      pinCode: "",
      city: "",
      state: "",
    );

    await customerProvider
        .saveCustomer(customer);

    sessionProvider
        .markProfileCompleted();

    if (!mounted) return;

    context.go(
      '/address?from=${widget.from}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          AppColors.background,
      appBar: AppBar(
        backgroundColor:
            AppColors.primaryGreen,
        foregroundColor:
            Colors.white,
        title: const Text(
          "Complete Profile",
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding:
                const EdgeInsets.all(20),
            children: [
              const Text(
                "Welcome to Green Marvels",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Please complete your profile.",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              TextFormField(
                controller:
                    nameController,
                validator: (value) {
                  if (value == null ||
                      value
                          .trim()
                          .isEmpty) {
                    return "Please enter your name";
                  }

                  return null;
                },
                decoration:
                    const InputDecoration(
                  labelText:
                      "Full Name *",
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 18),              DropdownButtonFormField<String>(
                value: selectedGender,
                decoration: const InputDecoration(
                  labelText: "Gender (Optional)",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Male",
                    child: Text("Male"),
                  ),
                  DropdownMenuItem(
                    value: "Female",
                    child: Text("Female"),
                  ),
                  DropdownMenuItem(
                    value: "Prefer not to say",
                    child: Text("Prefer not to say"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedGender = value;
                  });
                },
              ),

              const SizedBox(height: 18),

              TextFormField(
                controller: dobController,
                readOnly: true,
                onTap: () => pickDate(
                  dobController,
                ),
                decoration: const InputDecoration(
                  labelText:
                      "Date of Birth (Optional)",
                  suffixIcon: Icon(
                    Icons.calendar_month,
                  ),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 18),

              TextFormField(
                controller:
                    anniversaryController,
                readOnly: true,
                onTap: () => pickDate(
                  anniversaryController,
                ),
                decoration: const InputDecoration(
                  labelText:
                      "Anniversary (Optional)",
                  suffixIcon: Icon(
                    Icons.calendar_month,
                  ),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.primaryGreen,
                    foregroundColor:
                        Colors.white,
                    elevation: 0,
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),
                    ),
                  ),
                  onPressed: () async {
                    FocusScope.of(context)
                        .unfocus();

                    if (!_formKey
                        .currentState!
                        .validate()) {
                      return;
                    }

                    await saveProfile();
                  },
                  child: const Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),            ],
          ),
        ),
      ),
    );
  }
}