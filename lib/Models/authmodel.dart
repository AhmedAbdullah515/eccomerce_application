class AuthModel {
  final bool status;
  final String message;
  final Map<String, dynamic>? data;

  AuthModel({required this.status, required this.message, required this.data});
  factory AuthModel.fromjson(Map<String, dynamic> json) {
    return AuthModel(
      status: json["status"],
      message: json["message"],
      data: json["data"],
    );
  }
}
