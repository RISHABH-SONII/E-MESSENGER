import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget {
  Color buttonColor;
  String buttonName;
  Color textColor;
  double width;
  VoidCallback onClick;
  final bool isLoading;

  ///NEEDED ITEMS
  CommonButton({
    super.key,
    required this.buttonColor,
    required this.textColor,
    required this.onClick,
    required this.buttonName,
    required this.width,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        height: 55,
        width: width,
        decoration: BoxDecoration(color: buttonColor, borderRadius: BorderRadius.circular(30), boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 1.4,
            spreadRadius: 1.6,
            offset: const Offset(0, 0),
          ),
        ]),
        child: Center(
          child: isLoading
              ? SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(textColor),
                    strokeWidth: 2.0,
                  ),
                )
              : Text(
                  buttonName,
                  style: AppFonts.IbmPlexSans.copyWith(
                    fontWeight: FontWeight.w600,
                    color: textColor,
                    fontSize: 16,
                  ),
                ),
          /*Text(buttonName,
              style: AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.w600,
                  color: textColor, fontSize: 16)),*/
        ),
      ),
    );
  }
}
