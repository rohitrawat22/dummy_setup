import 'package:flutter/material.dart';

class AppDropdown<T> extends StatelessWidget {
  // REQUIRED
  final List<T> items;
  final ValueChanged<T?> onChanged;

  // OPTIONAL
  final T? value;
  final String Function(T)? labelBuilder;
  final double? height;
  final double? width;
  final Color? bgColor;
  final Color? borderColor;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final Widget? hint;
  final Widget? icon;
  final bool enabled;

  const AppDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.value,
    this.labelBuilder,
    this.height,
    this.width,
    this.bgColor,
    this.borderColor,
    this.borderRadius = 8,
    this.padding,
    this.hint,
    this.icon,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !enabled,
      child: Container(
        height: height,
        width: width,
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: enabled ? (bgColor ?? Colors.white) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor ?? Colors.grey.shade300),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<T>(
            value: value,
            hint: hint,
            isExpanded: true,
            icon: icon ?? const Icon(Icons.keyboard_arrow_down),
            items: items
                .map(
                  (item) => DropdownMenuItem<T>(
                    value: item,
                    child: Text(labelBuilder?.call(item) ?? item.toString()),
                  ),
                )
                .toList(),
            onChanged: enabled ? onChanged : null,
          ),
        ),
      ),
    );
  }
}
