import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:test_app/core/models/event_model.dart';
import 'package:test_app/core/repository/event_repository.dart';

part 'calendar_event.dart';
part 'calendar_state.dart';

class CalendarBloc extends Bloc<CalendarEvent, CalendarState> {
  final EventRepository repo;

  CalendarBloc(this.repo) : super(CalendarState.initial()) {
    on<LoadEvents>(_onLoadEvents);
    on<SelectDate>(_onSelectDate);
    on<AddNewEvent>(_onAddEvent);
    on<DeleteEvent>(_onDeleteEvent);
    on<GoToPrevMonth>(_onPrevMonth);
    on<GoToNextMonth>(_onNextMonth);
    on<GoToSpecificYear>(_onGoToSpecificYear);
    on<SelectNewDate>(_selectNewDate);

    // Shu yerda UpdateEventInList event handler
    on<UpdateEventInList>(_onUpdateEventInList);
  }

  // Handler for updating an edited event in the list
  void _onUpdateEventInList(UpdateEventInList event, Emitter<CalendarState> emit) {
    final updatedEvents = state.allEvents.map((e) {
      return e.id == event.updatedEvent.id ? event.updatedEvent : e;
    }).toList();

    emit(state.copyWith(allEvents: updatedEvents, dotsByDate: _buildDots(updatedEvents)));
  }

  void _selectNewDate(SelectNewDate event, Emitter<CalendarState> emit) {
    emit(state.copyWith(selectedDate: event.time));
  }

  void _onGoToSpecificYear(GoToSpecificYear event, Emitter<CalendarState> emit) async {
    final newFocusedMonth = DateTime(event.focusedMonth.year, event.focusedMonth.month, 1);
    final newSelectedDate = DateTime(
      event.focusedMonth.year,
      state.selectedDate.month,
      state.selectedDate.day,
    );

    emit(state.copyWith(
      focusedMonth: newFocusedMonth,
      selectedDate: newSelectedDate,
      isLoading: true,
      errorMessage: null,
    ));

    try {
      final events = await repo.getEvents();

      final filteredEvents = events.where((e) {
        final time = DateTime.tryParse(e.startTime ?? "") ?? DateTime.now();
        return time.year == newFocusedMonth.year;
      }).toList();

      emit(state.copyWith(
        allEvents: filteredEvents,
        dotsByDate: _buildDots(filteredEvents),
        isLoading: false,
      ));
    } catch (e) {
      log("Error: $e");
      emit(state.copyWith(isLoading: false, errorMessage: "Ma'lumotlarni yuklashda xatolik"));
    }
  }

  Future<void> _onLoadEvents(LoadEvents event, Emitter<CalendarState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final events = await repo.getEvents();
      emit(state.copyWith(allEvents: events, dotsByDate: _buildDots(events), isLoading: false));
    } catch (e) {
      debugPrint("Error----$e");
      emit(state.copyWith(isLoading: false, errorMessage: "Ma'lumotlarni yuklashda"));
    }
  }

  void _onSelectDate(SelectDate event, Emitter<CalendarState> emit) {
    emit(state.copyWith(
        selectedDate: DateTime(event.date.year, event.date.month, event.date.day)));
  }

  Future<void> _onAddEvent(AddNewEvent event, Emitter<CalendarState> emit) async {
    try {
      await repo.insertEvent(event.event);
      final events = await repo.getEvents();
      emit(state.copyWith(allEvents: events, dotsByDate: _buildDots(events)));
    } catch (e) {
      emit(state.copyWith(errorMessage: "Event qo‘shishda xatolik"));
    }
  }

  Future<void> _onDeleteEvent(DeleteEvent event, Emitter<CalendarState> emit) async {
    try {
      await repo.deleteEvent(event.id);
      final events = await repo.getEvents();
      emit(state.copyWith(allEvents: events, dotsByDate: _buildDots(events), isLoading: false, errorMessage: null));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void _onPrevMonth(GoToPrevMonth event, Emitter<CalendarState> emit) {
    final m = state.focusedMonth;
    final prev = DateTime(m.year, m.month - 1, 1);
    if (prev.year >= 1950) {
      emit(state.copyWith(focusedMonth: prev));
    }
  }

  void _onNextMonth(GoToNextMonth event, Emitter<CalendarState> emit) {
    final m = state.focusedMonth;
    final next = DateTime(m.year, m.month + 1, 1);
    if (next.year <= 2950) {
      emit(state.copyWith(focusedMonth: next));
    }
  }

  Map<DateTime, List<int>> _buildDots(List<Event> events) {
    final map = <DateTime, List<int>>{};
    for (final e in events) {
      final time = DateTime.tryParse(e.startTime ?? '') ?? DateTime.now();
      final endTime = DateTime.tryParse(e.endTime ?? '') ?? DateTime.now();
      final start = DateTime(time.year, time.month, time.day);
      final end = DateTime(endTime.year, endTime.month, endTime.day);
      final safeEnd = end.isBefore(start) ? start : end;

      for (var d = start; !d.isAfter(safeEnd); d = d.add(const Duration(days: 1))) {
        map.putIfAbsent(d, () => []);
        if (map[d]!.length < 3) {
          map[d]!.add(e.priorityColor!);
        }
      }
    }
    return map;
  }
}
