class SignupModel {
  final String? name;
  final String? phone;
  final String? passportNumber;
  final String? password;

  SignupModel({
    this.name,
    this.phone,
    this.passportNumber,
    this.password,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'passport_number': passportNumber,
        'password': password,
      };

  factory SignupModel.fromJson(Map<String, dynamic> json) => SignupModel(
        name: json['name'],
        phone: json['phone'],
        passportNumber: json['passport_number'],
        password: json['password'],
      );
}
