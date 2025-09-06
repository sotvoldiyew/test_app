part of 'add_event_bloc.dart';

class AddEventState extends Equatable {
  final Event? editedEvent;
  final int? eventId;
  final String title;
  final String description;
  final String location;
  final int? priorityColor;

  final String? startTime;
  final String? endTime;
  final bool isEditMode;
  final bool isSaving;
  final bool success;
  final String? error;

  // Constructor
   AddEventState({
    this.editedEvent,
    this.eventId,
    this.title = "",
    this.description = "",
    this.location = "",
    this.priorityColor,
    String? startTime,
    String? endTime,
    this.isSaving = false,
    this.success = false,
    this.error,
    this.isEditMode = false,
  })  : startTime = startTime ?? DateTime.now().toIso8601String(),
        endTime = endTime ?? DateTime.now().toIso8601String();

  // copyWith
  AddEventState copyWith({
    Event? editedEvent,
    int? eventId,
    String? title,
    String? description,
    String? location,
    int? priorityColor,
    String? startTime,
    String? endTime,
    bool? isSaving,
    bool? success,
    String? error,
    bool? isEditMode,
  }) {
    return AddEventState(
      editedEvent: editedEvent ?? this.editedEvent,
      eventId: eventId ?? this.eventId,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      priorityColor: priorityColor ?? this.priorityColor,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isSaving: isSaving ?? this.isSaving,
      success: success ?? this.success,
      error: error ?? this.error,
      isEditMode: isEditMode ?? this.isEditMode,
    );
  }

  @override
  List<Object?> get props => [
    editedEvent,
    eventId,
    title,
    description,
    location,
    priorityColor,
    startTime,
    endTime,
    isSaving,
    success,
    error,
    isEditMode,
  ];
}
