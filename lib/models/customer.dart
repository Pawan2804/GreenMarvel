class Customer {
  final String fullName;
  final String mobileNumber;
  final String gender;
  final String dateOfBirth;
  final String anniversary;

  final String addressType;
  final String houseNo;
  final String apartment;
  final String street;
  final String area;
  final String landmark;
  final String pinCode;
  final String city;
  final String state;

  Customer({
    required this.fullName,
    required this.mobileNumber,
    required this.gender,
    required this.dateOfBirth,
    required this.anniversary,
    required this.addressType,
    required this.houseNo,
    required this.apartment,
    required this.street,
    required this.area,
    required this.landmark,
    required this.pinCode,
    required this.city,
    required this.state,
  });

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "mobileNumber": mobileNumber,
      "gender": gender,
      "dateOfBirth": dateOfBirth,
      "anniversary": anniversary,
      "addressType": addressType,
      "houseNo": houseNo,
      "apartment": apartment,
      "street": street,
      "area": area,
      "landmark": landmark,
      "pinCode": pinCode,
      "city": city,
      "state": state,
    };
  }

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      fullName: json["fullName"] ?? "",
      mobileNumber: json["mobileNumber"] ?? "",
      gender: json["gender"] ?? "",
      dateOfBirth: json["dateOfBirth"] ?? "",
      anniversary: json["anniversary"] ?? "",
      addressType: json["addressType"] ?? "",
      houseNo: json["houseNo"] ?? "",
      apartment: json["apartment"] ?? "",
      street: json["street"] ?? "",
      area: json["area"] ?? "",
      landmark: json["landmark"] ?? "",
      pinCode: json["pinCode"] ?? "",
      city: json["city"] ?? "",
      state: json["state"] ?? "",
    );
  }
}