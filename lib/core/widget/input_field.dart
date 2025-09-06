    import 'package:flutter/material.dart';

    class InputField extends StatelessWidget {
      final String label;
      final String? hint;
      final int maxLines;
      final TextEditingController? controller;
      final Widget? suffix;
      final bool readOnly;
      final Function()? onTap;
      final Function(String)? onChanged;

      const InputField({
        super.key,
        required this.label,
        this.hint,
        this.maxLines = 1,
        this.controller,
        this.suffix,
        this.readOnly = false,
        this.onTap,
        this.onChanged,
      });

      @override
      Widget build(BuildContext context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: controller,
              maxLines: maxLines,
              readOnly: readOnly,
              onTap: onTap,
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hint,
                filled: true,
                fillColor: Colors.grey.shade100,
                suffixIcon: suffix,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 12,
                ),
              ),
            ),
          ],
        );
      }
    }
