import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_app/core/utils/contex_extension.dart';
import 'package:test_app/core/widget/custom_calendar.dart';
import 'package:test_app/core/widget/event_card.dart';
import 'package:test_app/feature/add_event/bloc/add_event_bloc.dart';
import 'package:test_app/feature/add_event/screen/add_event_screen.dart';
import 'package:test_app/feature/home/bloc/calendar_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  String _weekDayName(int weekday) {
    const weekdays = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday",
    ];
    return weekdays[weekday - 1];
  }

  String _monthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddEventBloc, AddEventState>(
      listenWhen: (o,n){
        final succes =  o.success != n.success;
        final isSaving =  o.isSaving != n.isSaving;
        return succes || isSaving;
      },
        listener: (context, state) {
          if (state.success) {
            context.read<CalendarBloc>().add(LoadEvents());

            if (state.editedEvent != null && state.editedEvent!.startTime != null) {

              final newSelectedDate = DateTime.parse(state.editedEvent!.startTime!);


              context.read<CalendarBloc>().add(SelectDate(newSelectedDate));
              context.read<CalendarBloc>().add(GoToSpecificYear(newSelectedDate));
            }
          }
        },




        child: Scaffold(
      backgroundColor: Color(0xfff8f8f8),
      appBar: AppBar(
        backgroundColor: const Color(0xfff8f8f8),
        scrolledUnderElevation: 0,
        centerTitle: true,
        elevation: 0,
        title: BlocBuilder<CalendarBloc, CalendarState>(
          builder: (context, state) {
            return InkWell(splashColor: Colors.transparent,hoverColor: Colors.transparent,highlightColor: Colors.transparent,
              onTap: () async {
                final selectedYear = await showDialog<int>(
                  context: context,
                  builder: (_) {
                    return AlertDialog(
                      title: const Text("Select Year"),
                      content: SizedBox(
                        width: 300.w,
                        height: 300.h,
                        child: YearPicker(
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                          initialDate: state.focusedMonth,
                          selectedDate: state.focusedMonth,
                          onChanged: (date) {
                            Navigator.pop(context, date.year);
                          },
                        ),
                      ),
                    );
                  },
                );
                if (selectedYear != null && context.mounted) {
                  final newDate = DateTime(
                    selectedYear,
                    state.focusedMonth.month,
                    state.focusedMonth.day,
                  );
                  context.read<CalendarBloc>().add(GoToSpecificYear(newDate));
                }
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Text(
                    _weekDayName(state.selectedDate.weekday),
                    style: context.textTheme.labelLarge?.copyWith(

                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 2),


                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "${state.selectedDate.day} "
                            "${_monthName(state.selectedDate.month)} "
                            "${state.selectedDate.year}",
                        style: context.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(width: 6),
                      SvgPicture.asset(
                        "assets/icons/arrev.svg",color: Colors.grey[600],
                        width: 8,
                        height: 8,
                      ),
                    ],
                  ),
                ],
              )
            );
          },
        ),

      ),

      body: BlocBuilder<CalendarBloc, CalendarState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.errorMessage != null) {
            return Center(child: Text(state.errorMessage!));
          }

          return Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16.h),
            child: Column(
              children: [
                CustomCalendar(
                  focusedMonth: state.focusedMonth,
                  selectedDate: state.selectedDate,
                  dotsByDate: state.dotsByDate,
                  onPrev: () {
                    context.read<CalendarBloc>().add(GoToPrevMonth());
                  },
                  onNext: () {
                    context.read<CalendarBloc>().add(GoToNextMonth());
                  },
                  onSelectDate: (day) {
                    context.read<CalendarBloc>().add(SelectDate(day));
                  },
                ),

                 SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Schedule",
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    MaterialButton(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      height: 40.h,
                      color: Color(0xff009fee),
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      child: Center(
                        child: Text(
                          "+ Add Event",
                          style: context.textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AddEventScreen(),
                          ),
                        );
                        if (result == true && context.mounted) {
                          context.read<CalendarBloc>().add(LoadEvents());
                        }
                      },
                    ),
                  ],
                ),

                Expanded(
                  child: Builder(
                    builder: (context) {
                      final events = state.allEvents
                          .where(
                            (e) {
                              final time = DateTime.tryParse(e.startTime??'')??DateTime.now();

                              final value=  time.year == state.selectedDate.year &&
                                  time.month == state.selectedDate.month &&
                                  time.day == state.selectedDate.day;

                              return value;
                            }
                          )
                          .toList();
                      if (events.isEmpty) {
                        return const Center(
                          child: Text("Hech qanday event yo‘q"),
                        );
                      }
                      return ListView.builder(
                        itemCount: events.length,
                        itemBuilder: (context, index) {
                          final event = events[index];

                          log("ID--- ${event.id} ---${event.location}");
                          return EventCard(event: event);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ),
);
  }
}
