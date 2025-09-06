import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'package:test_app/core/datasource/event_db.dart';
import 'package:test_app/core/models/event_model.dart';

part 'add_event_event.dart';
part 'add_event_state.dart';

class AddEventBloc extends Bloc<AddEventEvent, AddEventState> {
  final EventDB db;

  static const int _defaultColor = 0xFFc6e6f6;

  AddEventBloc(this.db) : super(AddEventState()) {
    on<UpdateName>((event, emit) {
      emit(state.copyWith(title: event.value, error: null, success: false));
    });

    on<UpdateDesc>((event, emit) {
      emit(state.copyWith(description: event.value, error: null, success: false));
    });

    on<UpdateLocation>((event, emit) {
      emit(state.copyWith(location: event.value, error: null, success: false));
    });

    on<UpdateColor>((event, emit) {
      emit(state.copyWith(priorityColor: event.value, error: null, success: false));
    });

    on<UpdateStartTime>((event, emit) {
      emit(state.copyWith(startTime: event.value.toIso8601String(), error: null, success: false));
    });

    on<UpdateEndTime>((event, emit) {
      emit(state.copyWith(endTime: event.value.toIso8601String(), error: null, success: false));
    });

    on<SetEditMode>((event, emit) {
      emit(state.copyWith(
        isEditMode: event.isEdit,
        eventId: event.event?.id,
        title: event.event?.title ?? '',
        description: event.event?.description ?? '',
        location: event.event?.location ?? '',
        priorityColor: event.event?.priorityColor ?? _defaultColor,
        startTime: event.event?.startTime,
        endTime: event.event?.endTime,
        error: null,
        success: false,
      ));
    });

    on<SubmitEvent>(_onSubmitEvent);
  }

  Future<void> _onSubmitEvent(
      SubmitEvent event, Emitter<AddEventState> emit) async {
    // Validatsiya
    if (event.newTitle.trim().isEmpty) {
      emit(state.copyWith(error: "Event nomi kiritilishi kerak", success: false));
      return;
    }

    if (event.newStartTime.isEmpty || event.newEndTime.isEmpty) {
      emit(state.copyWith(
          error: "Boshlanish va tugash vaqti bosh", success: false));
      return;
    }

    if (DateTime.parse(state.endTime!).isBefore(DateTime.parse(state.startTime!))) {
      emit(state.copyWith(
        error: "Tugash vaqti boshlanishidan oldin bo‘lishi mumkin emas",
        success: false,
      ));
      return;
    }


    emit(state.copyWith(isSaving: true, error: null, success: false));

    try {

      final newEvent = Event(
        id:event.oldEventModel.id,
        title:event.newTitle.trim() ,
        description: event.newDescription.trim(),
        location: event.newLocation.trim(),
        priorityColor: event.newColor,
        startTime: event.newStartTime,
        endTime: event.newEndTime,
      );

      if (state.isEditMode) {
        log("Update event working: ${newEvent.id}");
        await db.updateEvent(newEvent);
      } else {
        log("Insert event working");
        await db.insertEvent(newEvent);
      }

      emit(state.copyWith(isSaving: false, success: true, error: null));
    } catch (err, st) {
      debugPrint("AddEventBloc error: $err\n$st");
      emit(state.copyWith(
          isSaving: false,
          error: "Ma'lumot saqlashda xatolik yuz berdi",
          success: false));
    }
  }
}
