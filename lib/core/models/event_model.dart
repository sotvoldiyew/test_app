import 'dart:developer';
import 'package:equatable/equatable.dart';

class Event extends Equatable {
  final int? id;
  final String title;
  final String? description;
  final String? location;
  final String? startTime; // ISO String sifatida saqlaymiz
  final String? endTime;   // ISO String sifatida saqlaymiz
  final int? priorityColor;

  const Event({
    this.id,
    required this.title,
    this.description = '',
    this.location = '',
    this.startTime,
    this.endTime,
    this.priorityColor = 0xFFc6e6f6,
  });

  Event copyWith({
    int? id,
    String? title,
    String? description,
    String? location,
    String? startTime,
    String? endTime,
    int? priorityColor,
  }) {
    return Event(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      priorityColor: priorityColor ?? this.priorityColor,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description ?? '',
      'location': location ?? '',
      'priorityColor': priorityColor ?? 0xFFc6e6f6,
      'startTime': startTime ?? '',
      'endTime': endTime ?? '',
    };
  }

  factory Event.fromMap(Map<String, dynamic> map) {
    log("Start time from DB --- ${map['startTime']}");
    log("End time from DB --- ${map['endTime']}");

    return Event(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: (map['description'] ?? '') as String,
      location: (map['location'] ?? '') as String,
      startTime: (map['startTime'] ?? '') as String,
      endTime: (map['endTime'] ?? '') as String,
      priorityColor: map['priorityColor'] ?? 0xFFc6e6f6,
    );
  }

  DateTime get startDateTime =>
      startTime!.isNotEmpty ? DateTime.parse(startTime!) : DateTime.now();

  DateTime get endDateTime =>
      endTime!.isNotEmpty ? DateTime.parse(endTime!) : DateTime.now();

  Duration get duration => endDateTime.difference(startDateTime);

  bool get isAllDay =>
      startDateTime.hour == 0 &&
          startDateTime.minute == 0 &&
          endDateTime.hour == 23 &&
          endDateTime.minute == 59;

  @override
  List<Object?> get props =>
      [id, title, description, location, startTime, endTime, priorityColor];
}
