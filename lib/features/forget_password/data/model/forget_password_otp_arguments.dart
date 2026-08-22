class ForgetPassOtpArguments {
  final bool? isPhone;
  final String user;
   String? resetToken;
   final Function(String) onSubmit;
 

  ForgetPassOtpArguments({
    required this.isPhone,
    required this.user,
    required this.onSubmit,
    this.resetToken

  });
}

class EditEmailOrPhoneArguments {
  final String? type;
  final String? user;
 

  EditEmailOrPhoneArguments({
    required this.type,
    required this.user,

  });
}

class EmailOrPhoneArguments {
  final bool isEmail;
 

 

  EmailOrPhoneArguments({
    required this.isEmail,


  });
}