
String? validInput(String val, String type , [ int? min, int? max]) {

  if (val.isEmpty) {
    return "$type can't be empty";
  }

  if (type == "Full name") {
    if (min != null && val.length < min) return "Full name can't be less than $min characters";
    if (max != null && val.length > max) return "Full name can't be more than $max characters";
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(val)) {
      return "Full name must contain only letters";
    }
  }

  // if (type == "Phone number") {
  //   String cleaned = val.replaceAll(RegExp(r'[^\d+]'), '');
  //   if (!RegExp(r'^\+\d{7,15}$').hasMatch(cleaned)) {
  //     return "Phone number must be in international format (+962...)";
  //   }
  // }

  if (type == "Address") {
    if (min != null && val.length < min) return "Address can't be less than $min characters";
    if (max != null && val.length > max) return "Address can't be more than $max characters";
  }

  if (type == "Password") {
    if (min != null && val.length < min) return "Password can't be less than $min characters";
    if (max != null && val.length > max) return "Password can't be more than $max characters";
    if (!RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&])').hasMatch(val)) {
      return "Password must contain letters, numbers and special characters";
    }
  }

  return null;

}
