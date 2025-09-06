import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/core/models/event_model.dart';
import 'package:test_app/core/datasource/event_db.dart';
import 'package:test_app/core/utils/contex_extension.dart';
import 'package:test_app/core/widget/color_picker.dart';
import 'package:test_app/core/widget/input_field.dart';
import 'package:test_app/feature/add_event/bloc/add_event_bloc.dart';
import 'package:test_app/feature/home/bloc/calendar_bloc.dart';

class EditEventScreen extends StatelessWidget {
  final Event event;

  const EditEventScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final startTime = DateTime.tryParse(event.startTime??'');
    final endTime = DateTime.tryParse(event.endTime??'');
    final nameController = TextEditingController(text: event.title);
    final descController = TextEditingController(text: event.description);
    final locationController = TextEditingController(text: event.location);

    /// check nullable start and ednTimes

    final dateController = TextEditingController(
      text:
          "${startTime!.year}-${startTime!.month.toString().padLeft(2, '0')}-${startTime!.day.toString().padLeft(2, '0')}",
    );
    final startTimeController = TextEditingController(
      text:
          "${startTime!.hour.toString().padLeft(2, '0')}:${startTime!.minute.toString().padLeft(2, '0')}",
    );
    final endTimeController = TextEditingController(
      text:
          "${endTime!.hour.toString().padLeft(2, '0')}:${endTime!.minute.toString().padLeft(2, '0')}",
    );

    final now = DateTime.now().toString()
;
    final ValueNotifier<int> selectedColor = ValueNotifier(event.priorityColor??0xffC6E6F6);
    final ValueNotifier<String> newStartTime = ValueNotifier(event.startTime??now);
    final ValueNotifier<String> newEndTime = ValueNotifier(event.endTime??now);

    return BlocProvider(
      create: (_) => AddEventBloc(EventDB.instance)
        ..add(UpdateName(event.title))
        ..add(UpdateDesc(event.description!))
        ..add(UpdateLocation(event.location!))
        ..add(UpdateColor(event.priorityColor!))
        ..add(UpdateStartTime(startTime!))
        ..add(UpdateEndTime(endTime!)),
      child: BlocConsumer<AddEventBloc, AddEventState>(
        listener: (context, state) {
          if (state.success) {
            Navigator.pop(context, true);
          }
          if (state.error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error!)));
          }
        },
        builder: (context, state) {
          final bloc = context.read<AddEventBloc>();

          final stateStartTime = DateTime.tryParse(state.startTime??"");
          final stateEndTime = DateTime.tryParse(state.endTime??"");

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              centerTitle: true,
              title: const Text("Edit Event"),
            ),
            body: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InputField(
                      label: "Event name",
                      hint: "Enter event name",
                      controller: nameController,
                      onChanged: (v) => bloc.add(UpdateName(v)),
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      label: "Event description",
                      hint: "Enter event details",
                      maxLines: 3,
                      controller: descController,
                      onChanged: (v) => bloc.add(UpdateDesc(v)),
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      label: "Event location",
                      hint: "Enter event location",
                      controller: locationController,
                      suffix: const Icon(Icons.location_on, color: Colors.blue),
                      onChanged: (v) => bloc.add(UpdateLocation(v)),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Priority color",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ColorPickerMenu(
                      currentColor: state.priorityColor,
                      colors: const [
                        Color(0xffc6e6f6),
                        Color(0xFFf6cfc6),
                        Color(0xFFf6e3c6),
                      ],
                      onSelected: (colorValue) {
                        selectedColor.value = colorValue;
                        bloc.add(UpdateColor(colorValue));
                      },
                    ),
                    const SizedBox(height: 20),
                    InputField(
                      label: "Date",
                      hint: "Pick a date",
                      controller: dateController,
                      readOnly: true,
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: stateStartTime,
                          firstDate: DateTime(1950),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          final newStart = DateTime(
                            picked.year,
                            picked.month,
                            picked.day,
                            stateStartTime!.hour,
                            stateStartTime.minute,
                          );
                          final newEnd = DateTime(
                            picked.year,
                            picked.month,
                            picked.day,
                            stateEndTime!.hour,
                            stateEndTime.minute,
                          );

                          newEndTime.value = newEnd.toString();
                          newStartTime.value = newStart.toString();
                          bloc.add(UpdateStartTime(newStart));
                          bloc.add(UpdateEndTime(newEnd));

                          dateController.text =
                              "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
                        }
                      },
                      suffix: const Icon(Icons.calendar_today),
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      label: "Start Time",
                      hint: "Pick a start time",
                      controller: startTimeController,
                      readOnly: true,
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.fromDateTime(stateStartTime!),
                        );
                        if (picked != null) {
                          final newTime = DateTime(
                            stateStartTime.year,
                            stateStartTime.month,
                            stateStartTime.day,
                            picked.hour,
                            picked.minute,
                          );
                          bloc.add(UpdateStartTime(newTime));
                          newStartTime.value = newTime.toString();
                          startTimeController.text =
                              "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      label: "End Time",
                      hint: "Pick an end time",
                      controller: endTimeController,
                      readOnly: true,
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.fromDateTime(stateStartTime!),
                        );
                        if (picked != null) {

                          final newTime = DateTime(
                            stateStartTime.year,
                            stateStartTime.month,
                            stateStartTime.day,
                            picked.hour,
                            picked.minute,
                          );

                          newEndTime.value = newTime.toString();
                          bloc.add(UpdateEndTime(newTime));

                          endTimeController.text =
                              "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
                        }
                      },
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child:ElevatedButton(
                onPressed: () {
                  if (!state.isSaving) {
                    // Edit rejimga o'tish
                    bloc.add(SetEditMode(isEdit: true, event: event));

                    // Yangi vaqtni CalendarBloc ga yuborish
                    final time = DateTime.tryParse(newStartTime.value);
                    if (time != null) {
                      context.read<CalendarBloc>().add(SelectNewDate(time: time));
                    }

                    // Eventni submit qilish (submitEvent emas, event orqali)
                    bloc.add(SubmitEvent(
                      newColor: selectedColor.value,
                      newDescription: descController.text,
                      newLocation: locationController.text,
                      newTitle: nameController.text,
                      newStartTime: newStartTime.value,
                      newEndTime: newEndTime.value,
                      oldEventModel: event, // eski event obyektini yuboramiz
                    ));
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: state.isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                  "Save",
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
              )

              ,

            ),
          );
        },
      ),
    );
  }
}
