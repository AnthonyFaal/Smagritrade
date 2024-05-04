class FormValidator {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an email address.';
    }

    // Add your email validation logic here
    // You can use regular expressions or any other method to validate the email format

    return null; // Return null if validation succeeds
  }

  static String? validateContact(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an phone number.';
    }
    else if (value.length!=10){
      return 'Phone number must be 10 digits';
    }


    return null; // Return null if validation succeeds
  }


  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password.';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters long.';
    }

    return null; 
  }
}