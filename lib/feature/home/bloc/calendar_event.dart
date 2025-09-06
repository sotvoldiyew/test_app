part of 'calendar_bloc.dart';

abstract class CalendarEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadEvents extends CalendarEvent {}
class SelectNewDate extends CalendarEvent {
  final DateTime time;

   SelectNewDate({required this.time});
}

class SelectDate extends CalendarEvent {
  final DateTime date;

  SelectDate(this.date);

  @override
  List<Object?> get props => [date];
}

class AddNewEvent extends CalendarEvent {
  final Event event;

  AddNewEvent(this.event);

  @override
  List<Object?> get props => [event];
}

class GoToSpecificYear extends CalendarEvent {
  final DateTime focusedMonth;
   GoToSpecificYear(this.focusedMonth);

  @override
  List<Object?> get props => [focusedMonth];
}

class DeleteExistingEvent extends CalendarEvent {
  final int id;

  DeleteExistingEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class DeleteEvent extends CalendarEvent {
  final int id;
  DeleteEvent(this.id);
}

class GoToPrevMonth extends CalendarEvent {}

class GoToNextMonth extends CalendarEvent {}

class UpdateEventInList extends CalendarEvent {
  final Event updatedEvent;
  UpdateEventInList(this.updatedEvent);
}
