part of 'calendar_bloc.dart';

class CalendarState extends Equatable {
  final List<Event> allEvents;
  final DateTime focusedMonth;
  final DateTime selectedDate;
  final Map<DateTime, List<int>> dotsByDate;
  final bool isLoading;
  final String? errorMessage;

  const CalendarState({
    required this.allEvents,
    required this.focusedMonth,
    required this.selectedDate,
    required this.dotsByDate,
    this.isLoading = false,
    this.errorMessage,
  });

  factory CalendarState.initial() {
    final now = DateTime.now();
    return CalendarState(
      allEvents: const [],
      focusedMonth: DateTime(now.year, now.month),
      selectedDate: DateTime(now.year, now.month, now.day),
      dotsByDate: const {},
      isLoading: false,
      errorMessage: null,
    );
  }

  CalendarState copyWith({
    List<Event>? allEvents,
    DateTime? focusedMonth,
    DateTime? selectedDate,
    Map<DateTime, List<int>>? dotsByDate,
    bool? isLoading,
    String? errorMessage,
  }) {
    return CalendarState(
      allEvents: allEvents ?? this.allEvents,
      focusedMonth: focusedMonth ?? this.focusedMonth,
      selectedDate: selectedDate ?? this.selectedDate,
      dotsByDate: dotsByDate ?? this.dotsByDate,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props =>
      [allEvents, focusedMonth, selectedDate, dotsByDate, isLoading, errorMessage];
}
