import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:test_app/core/models/event_model.dart';
import 'package:test_app/core/utils/contex_extension.dart';
import 'package:test_app/feature/edit/screen/edit_screen.dart';
import 'package:test_app/feature/home/bloc/calendar_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EventDetailsScreen extends StatelessWidget {
  final Event event;

  const EventDetailsScreen({super.key, required this.event});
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
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(mainAxisAlignment: MainAxisAlignment.start,crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            decoration:  BoxDecoration(
              color: selectTextColor(event.priorityColor!),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: (){},
                        //     Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (_) => EditEventScreen(event: event)),
                        // ),
                        icon: const Icon(Icons.edit, color: Colors.white),
                        label: const Text(
                          "Edit",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10.h),

                  // Event Title
                  Text(
                    event.title,
                    style: context.textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontSize: 26.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 6.h),


                  Row(
                    children: [
                      SvgPicture.asset(
                        "assets/icons/chas.svg",
                        color: Colors.white,
                        width: 15.w,
                        height: 15.h,
                      ),
                      SizedBox(width: 6.w),
                      Builder(
                        builder: (context) {
                          final time = DateTime.tryParse(event.startTime??'') ?? DateTime.now();
                          final endTime = DateTime.tryParse(event.endTime??'') ?? DateTime.now();

                          return Text(
                            "${DateFormat.Hm().format(time)} – ${DateFormat.Hm().format(endTime)}",
                            style: context.textTheme.labelMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          );
                        }
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),

                  // Location
                  Row(
                    children: [
                      // const Icon(Icons.location_on, color: Colors.white, size: 18),
                      SvgPicture.asset(
                        color: Colors.white,
                        "assets/icons/Vector.svg",
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        event.location!,
                        style: context.textTheme.labelMedium?.copyWith(
                          color: Colors.white,fontWeight: FontWeight.w400
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Description
                Text(
                  "Description",
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  event.description!,
                  style: context.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          Padding(
            padding: EdgeInsets.all(16.w),
            child: SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[50],
                  foregroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                icon: const Icon(Icons.delete_outline),
                label: const Text("Delete Event"),
                onPressed: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Delete Event"),
                      content: const Text(
                        "Are you sure you want to delete this event?",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text(
                            "Delete",
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );

                  if (confirm == true && context.mounted) {
                    context.read<CalendarBloc>().add(DeleteEvent(event.id!));
                    Navigator.pop(context, true);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
