import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Custom text field widget with consistent styling and validation
class CustomTextField extends StatefulWidget {
  final String label;
  final String? hint;
  final String? initialValue;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool enabled;
  final int? maxLines;
  final int? maxLength;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final TextEditingController? controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isRequired;
  final double? width;
  final EdgeInsetsGeometry? contentPadding;

  const CustomTextField({
    super.key,
    required this.label,
    this.hint,
    this.initialValue,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.enabled = true,
    this.maxLines = 1,
    this.maxLength,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.isRequired = false,
    this.width,
    this.contentPadding,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late TextEditingController _controller;
  bool _obscureText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);
    _obscureText = widget.obscureText;
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label with required indicator
          Row(
            children: [
              Text(
                widget.label,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if (widget.isRequired) ...[
                const SizedBox(width: 4),
                Text(
                  '*',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          // Text field
          TextFormField(
            controller: _controller,
            keyboardType: widget.keyboardType,
            obscureText: _obscureText,
            enabled: widget.enabled,
            maxLines: widget.maxLines,
            maxLength: widget.maxLength,
            validator: widget.validator,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onSubmitted,
            decoration: InputDecoration(
              hintText: widget.hint,
              prefixIcon: widget.prefixIcon,
              suffixIcon: widget.obscureText
                  ? IconButton(
                      icon: Icon(
                        _obscureText ? Icons.visibility : Icons.visibility_off,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    )
                  : widget.suffixIcon,
              contentPadding: widget.contentPadding ??
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              filled: true,
              fillColor: widget.enabled
                  ? Theme.of(context).colorScheme.surface
                  : Theme.of(context).colorScheme.surface.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// Specialized text field for currency input
class CurrencyTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final double? initialValue;
  final bool enabled;
  final String? Function(double?)? validator;
  final void Function(double)? onChanged;
  final TextEditingController? controller;
  final bool isRequired;

  const CurrencyTextField({
    super.key,
    required this.label,
    this.hint,
    this.initialValue,
    this.enabled = true,
    this.validator,
    this.onChanged,
    this.controller,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      label: label,
      hint: hint ?? '0.00',
      initialValue: initialValue?.toStringAsFixed(2),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      enabled: enabled,
      isRequired: isRequired,
      controller: controller,
      prefixIcon: const Icon(Icons.attach_money),
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return 'This field is required';
        }
        if (value != null && value.isNotEmpty) {
          final amount = double.tryParse(value);
          if (amount == null) {
            return 'Please enter a valid amount';
          }
          if (amount < 0) {
            return 'Amount cannot be negative';
          }
          if (amount > AppConstants.maxAmount) {
            return 'Amount is too large';
          }
        }
        return null;
      },
      onChanged: (value) {
        if (value != null && value.isNotEmpty) {
          final amount = double.tryParse(value);
          if (amount != null) {
            onChanged?.call(amount);
          }
        }
      },
    );
  }
}

/// Specialized text field for date input
class DateTextField extends StatelessWidget {
  final String label;
  final DateTime? initialValue;
  final bool enabled;
  final String? Function(DateTime?)? validator;
  final void Function(DateTime)? onChanged;
  final bool isRequired;

  const DateTextField({
    super.key,
    required this.label,
    this.initialValue,
    this.enabled = true,
    this.validator,
    this.onChanged,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      label: label,
      hint: 'Select date',
      initialValue: initialValue != null
          ? '${initialValue!.day}/${initialValue!.month}/${initialValue!.year}'
          : null,
      enabled: false,
      isRequired: isRequired,
      prefixIcon: const Icon(Icons.calendar_today),
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return 'This field is required';
        }
        return null;
      },
    );
  }
}
