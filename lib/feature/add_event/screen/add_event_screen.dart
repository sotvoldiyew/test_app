import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/core/datasource/event_db.dart';
import 'package:test_app/core/models/event_model.dart';
import 'package:test_app/core/widget/color_picker.dart';
import 'package:test_app/core/widget/input_field.dart';
import 'package:test_app/feature/add_event/bloc/add_event_bloc.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final title = ValueNotifier('');
  final desc = ValueNotifier('');
  final loc = ValueNotifier('');
  final color = ValueNotifier(0xffc6e6f6);
  late final ValueNotifier<String> sTime;
late  final ValueNotifier<String> eTime;

  @override
  void initState() {
    final today = DateTime.now().toString();
    sTime =ValueNotifier(today);
     eTime =ValueNotifier(today);
    super.initState();
  }





  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddEventBloc(EventDB.instance),
      child: BlocConsumer<AddEventBloc, AddEventState>(
        listener: (context, state) {
          if (state.success) {
            Navigator.pop(context, true);
          }
          if (state.error != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.error!)));
          }
        },
        builder: (context, state) {


          final bloc = context.read<AddEventBloc>();

          // Helper functions
          DateTime getStartTime() => DateTime.tryParse(state.startTime!) ?? DateTime.now();
          DateTime getEndTime() => DateTime.tryParse(state.endTime!) ?? DateTime.now();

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
                      onChanged: (v) {
                        title.value = v;
                        bloc.add(UpdateName(v));
                      },
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      label: "Event description",
                      hint: "Enter event details",
                      maxLines: 3,
                      onChanged: (v) {
                        desc.value = v;
                        bloc.add(UpdateDesc(v));
                      },
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      label: "Event location",
                      hint: "Enter event location",
                      suffix: const Icon(Icons.location_on, color: Colors.blue),
                      onChanged: (v) {
                        loc.value = v;
                        bloc.add(UpdateLocation(v));
                      },
                    ),
                    const SizedBox(height: 20),
                    Text("Priority color",
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w500)),
                    const SizedBox(height: 10),
                    ColorPickerMenu(
                      currentColor: state.priorityColor,
                      colors: const [
                        Color(0xffc6e6f6),
                        Color(0xFFf6cfc6),
                        Color(0xFFf6e3c6),
                      ],
                      onSelected: (colorValue) {
                        color.value = colorValue;
                        bloc.add(UpdateColor(colorValue));
                      },
                    ),
                    const SizedBox(height: 20),

                    /// DATE PICKER
                    InputField(
                      label: "Date",
                      hint: "Pick a date",
                      controller: TextEditingController(
                        text: state.startTime?.split('T')[0],
                      ),
                      readOnly: true,
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: getStartTime(),
                          firstDate: DateTime(1950),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          final start = getStartTime();
                          final end = getEndTime();

                          final newStart = DateTime(
                              picked.year, picked.month, picked.day, start.hour, start.minute);
                          final newEnd = DateTime(
                              picked.year, picked.month, picked.day, end.hour, end.minute);

                          sTime.value = newStart.toString();
                          eTime.value = newEnd.toString();
                          // String sifatida saqlash
                          bloc.add(UpdateStartTime(newStart));
                          bloc.add(UpdateEndTime(newEnd));
                        }
                      },
                      suffix: const Icon(Icons.calendar_today),
                    ),
                    const SizedBox(height: 16),

                    /// START TIME
                    InputField(
                      label: "Start Time",
                      hint: "Pick a start time",
                      controller: TextEditingController(
                        text:
                        "${getStartTime().hour.toString().padLeft(2, '0')}:${getStartTime().minute.toString().padLeft(2, '0')}",
                      ),
                      readOnly: true,
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.fromDateTime(getStartTime()),
                        );
                        if (picked != null) {
                          final start = getStartTime();
                          final newStart = DateTime(
                              start.year, start.month, start.day, picked.hour, picked.minute);
                         sTime.value = newStart.toString();

                          bloc.add(UpdateStartTime(newStart));
                        }
                      },
                    ),
                    const SizedBox(height: 16),

                    /// END TIME
                    InputField(
                      label: "End Time",
                      hint: "Pick an end time",
                      controller: TextEditingController(
                        text:
                        "${getEndTime().hour.toString().padLeft(2, '0')}:${getEndTime().minute.toString().padLeft(2, '0')}",
                      ),
                      readOnly: true,
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.fromDateTime(getEndTime()),
                        );
                        if (picked != null) {
                          final end = getEndTime();
                          final newEnd = DateTime(
                              end.year, end.month, end.day, picked.hour, picked.minute);
                          eTime.value = newEnd.toString();
                          bloc.add(UpdateEndTime(newEnd));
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
              child: ElevatedButton(
                onPressed: (){
                  log('Is Saving== ${state.isSaving}');

                  if(!state.isSaving){
                    log('title--${title.value}');
                    log('dec--${desc.value}');
                    log('loc--${loc.value}');


                    bloc.add(SubmitEvent(newColor: color.value,
                        newDescription: desc.value,
                        newEndTime: eTime.value,
                        newLocation: loc.value,
                        newTitle: title.value,
                        newStartTime: sTime.value,
                        oldEventModel: Event(title: title.value),
                    ));
                  }
                },
                // state.isSaving ? null : () => bloc.add(SubmitEvent()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: state.isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                  "Add",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w400),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
