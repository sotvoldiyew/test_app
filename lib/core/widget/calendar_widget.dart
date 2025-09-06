// import 'package:flutter/material.dart';
// import 'package:test_app/core/models/event_model.dart';
//
// class CalendarWidget extends StatelessWidget {
//   final DateTime selectedDate;
//   final List<Event> events;
//   final ValueChanged<DateTime> onDateSelected;
//
//   const CalendarWidget({
//     super.key,
//     required this.selectedDate,
//     required this.events,
//     required this.onDateSelected,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final int daysInMonth =
//     DateUtils.getDaysInMonth(selectedDate.year, selectedDate.month);
//
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 7,
//         mainAxisSpacing: 6,
//         crossAxisSpacing: 6,
//       ),
//       itemCount: daysInMonth,
//       itemBuilder: (context, index) {
//         final day = DateTime(
//           selectedDate.year,
//           selectedDate.month,
//           index + 1,
//         );
//
//
//         final bool hasEvent = events.any((e) {
//           final start = DateTime.parse(e.startTime!);
//           final end = DateTime.parse(e.endTime!);
//
//
//           final startDate = DateTime(start.year, start.month, start.day);
//           final endDate = DateTime(end.year, end.month, end.day);
//
//           return day.isAtSameMomentAs(startDate) ||
//               day.isAtSameMomentAs(endDate) ||
//               (day.isAfter(startDate) && day.isBefore(endDate));
//         });
//
//
//         final bool isSelected = DateUtils.isSameDay(day, selectedDate);
//         final bool isToday = DateUtils.isSameDay(day, DateTime.now());
//
//         return GestureDetector(
//           onTap: () => onDateSelected(day),
//           child: Container(
//             decoration: BoxDecoration(
//               color: isSelected ? Colors.blue : Colors.transparent,
//               shape: BoxShape.circle,
//             ),
//             alignment: Alignment.center,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   "${day.day}",
//                   style: TextStyle(
//                     fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                     color: isSelected
//                         ? Colors.white
//                         : (isToday ? Colors.blue : Colors.black),
//                   ),
//                 ),
//                 if (hasEvent)
//                   Container(
//                     margin: const EdgeInsets.only(top: 4),
//                     width: 6,
//                     height: 6,
//                     decoration: const BoxDecoration(
//                       color: Colors.red,
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
