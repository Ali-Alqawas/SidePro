import 'package:flutter/material.dart';
import '../core/constants/side_colors.dart';

/// SIDE Text Input Field - RTL Support with Icons
class SideInput extends StatefulWidget {
  final String? hint;
  final String? label;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool obscureText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool readOnly;
  final VoidCallback? onTap;
  final int maxLines;
  final TextDirection? textDirection;

  const SideInput({
    super.key,
    this.hint,
    this.label,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.readOnly = false,
    this.onTap,
    this.maxLines = 1,
    this.textDirection,
  });

  @override
  State<SideInput> createState() => _SideInputState();
}

class _SideInputState extends State<SideInput> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: widget.textDirection ?? TextDirection.rtl,
      child: TextFormField(
        controller: widget.controller,
        obscureText: _obscureText,
        keyboardType: widget.keyboardType,
        validator: widget.validator,
        onChanged: widget.onChanged,
        readOnly: widget.readOnly,
        onTap: widget.onTap,
        maxLines: widget.maxLines,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 14,
          color: SideColors.primary,
        ),
        decoration: InputDecoration(
          hintText: widget.hint,
          labelText: widget.label,
          prefixIcon: widget.prefixIcon != null
              ? Icon(widget.prefixIcon, color: SideColors.secondary)
              : null,
          suffixIcon: widget.obscureText
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: SideColors.primary.withValues(alpha: 0.5),
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : widget.suffixIcon != null
                  ? Icon(widget.suffixIcon, color: SideColors.primary.withValues(alpha: 0.5))
                  : null,
          filled: true,
          fillColor: SideColors.inputBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: SideColors.secondary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: SideColors.error, width: 1),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }
}

/// SIDE OTP Input Field
class SideOTPInput extends StatelessWidget {
  final int length;
  final void Function(String)? onCompleted;
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;

  const SideOTPInput({
    super.key,
    this.length = 4,
    this.onCompleted,
    required this.controllers,
    required this.focusNodes,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(length, (index) {
          return Container(
            width: 60,
            height: 60,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: TextFormField(
              controller: controllers[index],
              focusNode: focusNodes[index],
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: SideColors.primary,
              ),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: SideColors.inputBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: SideColors.secondary, width: 2),
                ),
              ),
              onChanged: (value) {
                if (value.isNotEmpty && index < length - 1) {
                  focusNodes[index + 1].requestFocus();
                } else if (value.isEmpty && index > 0) {
                  focusNodes[index - 1].requestFocus();
                }
                
                // Check if all fields are filled
                final otp = controllers.map((c) => c.text).join();
                if (otp.length == length && onCompleted != null) {
                  onCompleted!(otp);
                }
              },
            ),
          );
        }),
      ),
    );
  }
}

/// SIDE Search Input
class SideSearchInput extends StatelessWidget {
  final String? hint;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final VoidCallback? onTap;

  const SideSearchInput({
    super.key,
    this.hint,
    this.controller,
    this.onChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: BoxDecoration(
          color: SideColors.inputBackground,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: SideColors.lightShadow,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          onTap: onTap,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 14,
            color: SideColors.primary,
          ),
          decoration: InputDecoration(
            hintText: hint ?? 'اكتشف أحدث العروض',
            prefixIcon: const Icon(Icons.search, color: SideColors.secondary),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            hintStyle: TextStyle(
              fontFamily: 'Cairo',
              color: SideColors.primary.withValues(alpha: 0.5),
            ),
          ),
        ),
      ),
    );
  }
}
