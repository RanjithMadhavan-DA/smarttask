// To parse this JSON data, do
//
//     final smartTaskModel = smartTaskModelFromJson(jsonString);

import 'dart:convert';

SmartTaskModel smartTaskModelFromJson(String str) =>
    SmartTaskModel.fromJson(json.decode(str));

String smartTaskModelToJson(SmartTaskModel data) => json.encode(data.toJson());

class SmartTaskModel {
  String? title;
  String? description;
  String? is_completed;
  DateTime? due_date;
  String? priority;
  String? category;
  int? id;
  String? userId;
  DateTime? create_at;
  DateTime? update_at;

  SmartTaskModel({
    this.title,
    this.description,
    this.is_completed,
    this.due_date,
    this.priority,
    this.category,
    this.id,
    this.userId,
    this.create_at,
    this.update_at,
  });

  factory SmartTaskModel.fromJson(Map<String, dynamic> json) => SmartTaskModel(
    title: json["title"],
    description: json["description"],
    is_completed: json["is_completed"],
    due_date: json["due_date"] != null
        ? DateTime.parse(json["due_date"])
        : null,
    priority: json["priority"],
    category: json["category"],
    id: json["id"],
    userId: json["userId"],
    create_at: json["create_at"] != null
        ? DateTime.parse(json["create_at"])
        : null,
    update_at: json["update_at"] != null
        ? DateTime.parse(json["update_at"])
        : null,
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "description": description,
    "is_completed": is_completed,
    "due_date": due_date?.toIso8601String(),
    "priority": priority,
    "category": category,
    "id": id,
    "userId": userId,
    "create_at": create_at?.toIso8601String(),
    "update_at": update_at?.toIso8601String(),
  };
}
