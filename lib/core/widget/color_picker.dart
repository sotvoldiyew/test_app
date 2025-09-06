import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ColorPickerMenu extends StatelessWidget {
  final int? currentColor;
  final List<Color> colors;
  final ValueChanged<int> onSelected;

  const ColorPickerMenu({
    super.key,
    required this.currentColor,
    required this.colors,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(color: Color(0xffffffff),
      tooltip: "Rang tanlash",
      initialValue: currentColor,
      onSelected: onSelected,
      itemBuilder: (context) {
        return colors.map((color) {
          return PopupMenuItem<int>(
            value: color.value,
            child: Row(
              children: [
                SizedBox(width: 24.w,
                  height: 24.h,
                  child: DecoratedBox(

                    decoration: BoxDecoration(borderRadius:BorderRadiusGeometry.zero ,
                      color: color,
                      border: Border.all(color: Colors.black12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                if (currentColor == color.value)
                  const Icon(Icons.check, color: Colors.black),
              ],
            ),
          );
        }).toList();
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 28.h,
            width: 28.w,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color(currentColor ?? colors.first.value),
                // borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.black12),
              ),
            ),
          ),
           SizedBox(width: 6.w),
          const Icon(Icons.arrow_drop_down, color: Colors.black),
        ],
      ),
    );
  }
}
