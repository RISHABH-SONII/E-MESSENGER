import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/material.dart';

class CommonTextFieldWidget extends StatelessWidget {
  final String hint;
  final String? aboveText;
  final int? maxLength;
  final double? height;
  final bool obscureText;
  final bool? suffixIcon;
  final Function(String) onChanged;
  final bool? isEnable;
  TextInputType? keyboardType;
  final Function(String?) validator;
  int? maxLine;
  final TextEditingController controller;
  final bool? hasFocus;
  final bool? isObscure;

  CommonTextFieldWidget({
    super.key,
    this.maxLine,
    this.keyboardType,
    required this.hint,
    required this.obscureText,
    this.aboveText,
    this.suffixIcon,
    required this.controller,
    required this.onChanged,
    this.maxLength,
    this.height,
    this.isEnable,
    required this.validator,
    this.hasFocus,
    this.isObscure,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: keyboardType,
                  maxLength: maxLength ?? 50,
                  maxLines: maxLine ?? 1,
                  scrollPadding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom + 50 * 4),
                  style: AppFonts.IbmPlexSans.copyWith(color: AppColors.Blue),
                  decoration: InputDecoration(
                      hintText: hint,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Colors.grey.shade200, width: 1.5),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Colors.grey.shade200, width: 1.5),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      enabled: isEnable ?? true,
                      counterText: "",
                      hintStyle: AppFonts.IbmPlexSans.copyWith(
                          color: const Color(0xff8E8E8E),
                          fontSize: 15,
                          fontWeight: FontWeight.w300),
                      contentPadding:
                      const EdgeInsets.only(left: 20, bottom: 20, top: 5),
                      errorStyle: const TextStyle(height: 0),
                      border: InputBorder.none,
                      isDense: true,
                      fillColor: Colors.white,
                      filled: true),
                  onChanged: (value) {
                    onChanged(value);
                  },
                ),
              ),
              const SizedBox(
                width: 10,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
