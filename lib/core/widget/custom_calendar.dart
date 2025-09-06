import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:test_app/core/utils/contex_extension.dart';

class CustomCalendar extends StatelessWidget {
  final DateTime focusedMonth;
  final DateTime selectedDate;
  final Map<DateTime, List<int>> dotsByDate;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final ValueChanged<DateTime> onSelectDate;

  const CustomCalendar({
    super.key,
    required this.focusedMonth,
    required this.selectedDate,
    required this.dotsByDate,
    required this.onPrev,
    required this.onNext,
    required this.onSelectDate,
  });
  Color selectTextColor(int color) {
    if (color == 0xffc6e6f6) {
      return const Color(0xff009fee);
    } else if (color == 0xFFf6cfc6) {
      return const Color(0xFFee2b00);
    } else if (color == 0xFFf6e3c6) {
      return const Color(0xFFee8f00);
    } else {
      return const Color(0xFF424242);
    }
  }

  @override
  Widget build(BuildContext context) {
    final monthStart = DateTime(focusedMonth.year, focusedMonth.month, 1);
    final daysInMonth =
    DateUtils.getDaysInMonth(focusedMonth.year, focusedMonth.month);
    final firstWeekday = monthStart.weekday;
    final leadingEmpty = firstWeekday - 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Month title + arrows
        Row(
          children: [
            Text(
              DateFormat.yMMMM().format(focusedMonth),
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: onPrev,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chevron_left, size: 24),
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: onNext,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chevron_right, size: 24),
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        /// Weekday row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"
          ].map((d) {
            return Text(
              d,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Color(0xff969696),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 4),

        /// Calendar days
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 6,
            crossAxisSpacing: 6,
          ),
          itemCount: leadingEmpty + daysInMonth,
          itemBuilder: (context, index) {
            if (index < leadingEmpty) {
              return const SizedBox.shrink();
            }

            final day = index - leadingEmpty + 1;
            final date = DateTime(focusedMonth.year, focusedMonth.month, day);

            final isSelected = date.year == selectedDate.year &&
                date.month == selectedDate.month &&
                date.day == selectedDate.day;

            final dots = dotsByDate[DateTime(date.year, date.month, date.day)] ?? [];

            return GestureDetector(
              onTap: () => onSelectDate(date),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Container(
                    width: 30.w,
                    height: 30.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "$day",
                      style: context.textTheme.bodySmall?.copyWith(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.w500,
                      ),
                    ),
                  ),


                  if (dots.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 3.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          dots.length > 3 ? 3 : dots.length,
                              (i) => Container(
                            margin: EdgeInsets.symmetric(horizontal: 1.5.w),
                            width: 6.w,
                            height: 6.w,
                            decoration: BoxDecoration(
                              color: selectTextColor(dots[i]),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
