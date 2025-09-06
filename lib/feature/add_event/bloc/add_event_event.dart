part of 'add_event_bloc.dart';

abstract class AddEventEvent extends Equatable {
  const AddEventEvent();

  @override
  List<Object?> get props => [];
}

class UpdateName extends AddEventEvent {
  final String value;
  const UpdateName(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateDesc extends AddEventEvent {
  final String value;
  const UpdateDesc(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateLocation extends AddEventEvent {
  final String value;
  const UpdateLocation(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateColor extends AddEventEvent {
  final int value;
  const UpdateColor(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateStartTime extends AddEventEvent {
  final DateTime value;
  const UpdateStartTime(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateEndTime extends AddEventEvent {
  final DateTime value;
  const UpdateEndTime(this.value);

  @override
  List<Object?> get props => [value];
}

class SetEditMode extends AddEventEvent {
  final bool isEdit;
  final Event? event;
  const SetEditMode({required this.isEdit, this.event});

  @override
  List<Object?> get props => [isEdit, event];
}

class SubmitEvent extends AddEventEvent {
  final String newTitle;
  final String newDescription;
  final String newStartTime;
  final String newEndTime;
  final int newColor;
  final String newLocation;
  final Event oldEventModel;

  const SubmitEvent({
    required this.newColor,
    required this.newDescription,
    required this.newEndTime,
    required this.newLocation,
    required this.newTitle,
    required this.newStartTime,
    required this.oldEventModel,

}
);
}
