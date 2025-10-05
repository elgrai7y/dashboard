import 'package:equatable/equatable.dart';

class ErrorModel extends Equatable {
  ErrorModel({
    required this.message,
    required this.status,
  });

  final String? message;
  final int? status;

  factory ErrorModel.fromJson(Map<String, dynamic> json){
    return ErrorModel(
      message: json["message"],
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() => {
    "message": message,
    "status": status,
  };

  @override
  List<Object?> get props => [
    message, status, ];
}
