import 'package:flutter/material.dart';

/// Custom OTP input field with auto-focus functionality
class OtpInputField extends StatefulWidget {
  final Function(String) onCompleted;
  final FocusNode focusNode;
  final FocusNode? nextFocusNode;
  final bool isLast;

  const OtpInputField({
    super.key,
    required this.onCompleted,
    required this.focusNode,
    this.nextFocusNode,
    this.isLast = false,
  });

  @override
  State<OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<OtpInputField> {
  late final TextEditingController _controller;
  String _value = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    widget.focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (widget.focusNode.hasFocus) {
      _controller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: _controller.text.length,
      );
    }
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    
    // Calculate responsive size based on screen width
    // For 6 fields, each should take about 13-14% of screen width with spacing
    final fieldSize = size.width * 0.12; // Reduced from 0.15 to 0.12

    return Container(
      width: fieldSize,
      height: fieldSize,
      child: TextField(
        controller: _controller,
        focusNode: widget.focusNode,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: theme.textTheme.headlineMedium?.copyWith(
          fontSize: fieldSize * 0.4, // Responsive font size
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: theme.brightness == Brightness.dark
              ? Colors.white.withOpacity(0.1)
              : Colors.grey.withOpacity(0.1),
          contentPadding: EdgeInsets.zero, // Remove extra padding
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(fieldSize * 0.2), // Responsive border radius
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(fieldSize * 0.2),
            borderSide: BorderSide(
              color: theme.brightness == Brightness.dark
                  ? Colors.white.withOpacity(0.2)
                  : Colors.black.withOpacity(0.1),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(fieldSize * 0.2),
            borderSide: BorderSide(
              color: theme.colorScheme.primary,
              width: 2,
            ),
          ),
        ),
        onChanged: (value) {
          setState(() {
            _value = value;
          });

          if (value.isNotEmpty) {
            widget.onCompleted(value);
            
            if (widget.isLast) {
              widget.focusNode.unfocus();
            } else {
              widget.nextFocusNode?.requestFocus();
            }
          } else {
            // If field is cleared and it's not the first field, focus previous
            if (!widget.isLast && widget.nextFocusNode != null) {
              // Do nothing or handle backspace
            }
          }
        },
      ),
    );
  }
}