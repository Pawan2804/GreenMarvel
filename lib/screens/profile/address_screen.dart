import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../models/customer.dart';
import '../../providers/customer_provider.dart';

class AddressScreen extends StatefulWidget {
  final String from;

  const AddressScreen({
    super.key,
    required this.from,
  });

  @override
  State<AddressScreen> createState() =>
      _AddressScreenState();
}

class _AddressScreenState
    extends State<AddressScreen> {
  final _formKey = GlobalKey<FormState>();

  final houseController =
      TextEditingController();

  final apartmentController =
      TextEditingController();

  final streetController =
      TextEditingController();

  final areaController =
      TextEditingController();

  final landmarkController =
      TextEditingController();

  final pincodeController =
      TextEditingController();

  final cityController =
      TextEditingController();

  final stateController =
      TextEditingController();

  String addressType = "Home";

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      loadSavedAddress();
    });
  }

  void loadSavedAddress() {
    final customerProvider =
        Provider.of<CustomerProvider>(
      context,
      listen: false,
    );

    final customer =
        customerProvider.customer;

    if (customer == null) {
      return;
    }

    addressType =
        customer.addressType.isEmpty
            ? "Home"
            : customer.addressType;

    houseController.text =
        customer.houseNo;

    apartmentController.text =
        customer.apartment;

    streetController.text =
        customer.street;

    areaController.text =
        customer.area;

    landmarkController.text =
        customer.landmark;

    pincodeController.text =
        customer.pinCode;

    cityController.text =
        customer.city;

    stateController.text =
        customer.state;

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    houseController.dispose();
    apartmentController.dispose();
    streetController.dispose();
    areaController.dispose();
    landmarkController.dispose();
    pincodeController.dispose();
    cityController.dispose();
    stateController.dispose();

    super.dispose();
  }

  void fetchCityState(
    String pin,
  ) {
    if (pin == "560085") {
      cityController.text =
          "Bengaluru";

      stateController.text =
          "Karnataka";

      return;
    }

    if (pin == "560070") {
      cityController.text =
          "Bengaluru";

      stateController.text =
          "Karnataka";

      return;
    }

    cityController.clear();
    stateController.clear();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          AlertDialog(
        title: const Text(
          "Service Not Available",
        ),
        content: const Text(
          "Sorry! We currently do not deliver to your location.\n\nYou can continue browsing Green Marvels.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);

              context.go('/');
            },
            child: const Text(
              "OK",
            ),
          ),
        ],
      ),
    );
  }

  Future<void> saveAddress() async {
    final customerProvider =
        Provider.of<CustomerProvider>(
      context,
      listen: false,
    );

    final oldCustomer =
        customerProvider.customer;

    if (oldCustomer == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Please complete your profile first.",
          ),
        ),
      );

      return;
    }

    final updatedCustomer =
        Customer(
      fullName:
          oldCustomer.fullName,
      mobileNumber:
          oldCustomer.mobileNumber,
      gender: oldCustomer.gender,
      dateOfBirth:
          oldCustomer.dateOfBirth,
      anniversary:
          oldCustomer.anniversary,
      addressType:
          addressType,
      houseNo:
          houseController.text.trim(),
      apartment:
          apartmentController.text
              .trim(),
      street:
          streetController.text
              .trim(),
      area:
          areaController.text.trim(),
      landmark:
          landmarkController.text
              .trim(),
      pinCode:
          pincodeController.text
              .trim(),
      city:
          cityController.text.trim(),
      state:
          stateController.text.trim(),
    );

    await customerProvider
        .updateCustomer(
      updatedCustomer,
    );

    if (!mounted) return;

    if (widget.from ==
        "checkout") {
      context.go('/checkout');
    } else {
      context.go('/');
    }
  }

  Widget buildField(    TextEditingController controller,
    String label, {
    bool mandatory = true,
    bool readOnly = false,
    TextInputType keyboard = TextInputType.text,
    Function(String)? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
      ),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        keyboardType: keyboard,
        onChanged: onChanged,
        validator: mandatory
            ? (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return "Required";
                }

                return null;
              }
            : null,
        decoration: InputDecoration(
          labelText: mandatory
              ? "$label *"
              : "$label (Optional)",
          border: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(
              12,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Delivery Address",
        ),
        backgroundColor:
            AppColors.primaryGreen,
        foregroundColor:
            Colors.white,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding:
                const EdgeInsets.all(
              20,
            ),
            children: [
              DropdownButtonFormField<
                  String>(
                value: addressType,
                decoration:
                    const InputDecoration(
                  labelText:
                      "Address Type *",
                  border:
                      OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Home",
                    child: Text(
                      "Home",
                    ),
                  ),
                  DropdownMenuItem(
                    value: "Office",
                    child: Text(
                      "Office",
                    ),
                  ),
                  DropdownMenuItem(
                    value: "Other",
                    child: Text(
                      "Other",
                    ),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    addressType =
                        value!;
                  });
                },
              ),

              const SizedBox(
                height: 16,
              ),

              buildField(
                houseController,
                "House / Flat No.",
              ),

              buildField(
                apartmentController,
                "Apartment / Building",
                mandatory: false,
              ),

              buildField(
                streetController,
                "Street",
              ),

              buildField(
                areaController,
                "Area / Locality",
              ),

              buildField(
                landmarkController,
                "Landmark",
                mandatory: false,
              ),

              buildField(
                pincodeController,
                "PIN Code",
                keyboard:
                    TextInputType.number,
                onChanged: (value) {
                  if (value.length ==
                      6) {
                    fetchCityState(
                      value,
                    );
                  }
                },
              ),

              buildField(
                cityController,
                "City",
                mandatory: false,
                readOnly: true,
              ),

              buildField(
                stateController,
                "State",
                mandatory: false,
                readOnly: true,
              ),

              const SizedBox(
                height: 25,
              ),

              SizedBox(
                height: 55,
                child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors
                            .primaryGreen,
                    foregroundColor:
                        Colors.white,
                  ),
                  onPressed: () async {
                    if (!_formKey
                        .currentState!
                        .validate()) {
                      return;
                    }

                    await saveAddress();
                  },
                  child: const Text(
                    "Save & Continue",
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