import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'outlined',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    required this.onPressed,
  });

  final String buttonType, buttonName;
  final Color fontColor, outlineColor;
  final VoidCallback onPressed;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      vertical: ScreenUtil().setHeight(10),
      horizontal: ScreenUtil().setWidth(30),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );
    final label = CustomText(
      text: widget.buttonName,
      fontSize: ScreenUtil().setSp(12),
      color: widget.fontColor,
    );

    if (widget.buttonType.toLowerCase() == 'outlined') {
      return OutlinedButton(
        onPressed: widget.onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: widget.outlineColor),
        ),
        child: label,
      );
    }
    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ElevatedButton.styleFrom(padding: padding, shape: shape),
      child: label,
    );
  }
}
