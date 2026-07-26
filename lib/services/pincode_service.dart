class PincodeService {
  static const Map<String, String> serviceablePincodes = {
    "560085": "Bengaluru",
    "560050": "Bengaluru",
    "560070": "Bengaluru",
    "560019": "Bengaluru",
    "560026": "Bengaluru",
    "560082": "Bengaluru",
  };

  static bool isServiceable(String pincode) {
    return serviceablePincodes.containsKey(pincode);
  }

  static String getCity(String pincode) {
    return serviceablePincodes[pincode] ?? "";
  }
}