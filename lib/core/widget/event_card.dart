import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:test_app/core/models/event_model.dart';
import 'package:test_app/core/utils/contex_extension.dart';
import 'package:test_app/feature/event_details/screen/event_details_screen.dart';

class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback? onDelete;

  const EventCard({super.key, required this.event, this.onDelete});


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
    final timeFormat = DateFormat("HH:mm");
    final textColor = selectTextColor(event.priorityColor!);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h,),
      child: InkWell(
        borderRadius: BorderRadius.circular(15.r),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => EventDetailsScreen(event: event)),
        ),
        child: SizedBox(height: 110.h,
          child: DecoratedBox(

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),

            ),
            child: Column(
              children: [

                Expanded(
                  flex: 1,
                  child: SizedBox(width: double.infinity,
                    child: DecoratedBox(

                      decoration: BoxDecoration(
                        color:selectTextColor(event.priorityColor!) ,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(15.r),
                        ),
                      ),
                    ),
                  ),
                ),


                Expanded(
                  flex: 9,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(14.w),
                    decoration: BoxDecoration(
                      color:Color(event.priorityColor!) ,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(15.r),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                event.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.labelLarge?.copyWith(
                                  color: textColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            if (onDelete != null)
                              IconButton(
                                onPressed: onDelete,
                                icon: const Icon(Icons.delete, color: Colors.red),
                                splashRadius: 20,
                              ),
                          ],
                        ),

                        if (event.description!.isNotEmpty) ...[
                          SizedBox(height: 4.h),
                          Text(
                            event.description!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: textColor.withOpacity(0.9),
                            ),
                          ),
                        ],

                        const Spacer(),


                        Row(
                          children: [
                            SvgPicture.asset(
                              "assets/icons/chas.svg",
                              color: textColor,
                              width: 16.w,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              "${timeFormat.format(DateTime.parse(event.startTime!))} - ${timeFormat.format(DateTime.parse(event.endTime!))}",
                              style: context.textTheme.labelSmall?.copyWith(
                                color: textColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 12.w),
                            SvgPicture.asset(
                              "assets/icons/Vector.svg",
                              color: textColor,
                              width: 16.w,
                            ),
                            SizedBox(width: 6.w),
                            if (event.location!.isNotEmpty)
                              Expanded(
                                child: Text(
                                  event.location!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.labelSmall?.copyWith(
                                    color: textColor,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
