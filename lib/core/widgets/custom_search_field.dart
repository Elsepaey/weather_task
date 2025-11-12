import 'package:flutter/material.dart';
import 'package:jordon_task/core/utils/app_responsive.dart';

class CustomSearchField extends StatefulWidget {
  final String hintText;
  final void Function(String)? onSearch;
  final TextEditingController? controller;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? iconColor;
  final Color? textColor;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final String? initialValue;

  const CustomSearchField({
    super.key,
    required this.hintText,
    required this.onSearch,
    this.controller,
    this.backgroundColor,
    this.borderColor,
    this.iconColor,
    this.textColor,
    this.borderRadius = 12,
    this.padding,
    this.initialValue,
  });

  @override
  State<CustomSearchField> createState() => _CustomSearchFieldState();
}

class _CustomSearchFieldState extends State<CustomSearchField> {
  late final TextEditingController _controller;
  bool _showClearButton = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);
    _controller.addListener(() {
      setState(() {
        _showClearButton = _controller.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  void _handleSearch() {
    final query = _controller.text.trim();
    if (query.isNotEmpty && widget.onSearch != null) {
      FocusScope.of(context).unfocus();
      widget.onSearch!(query);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: widget.padding ??  EdgeInsets.all(8.s(context)),
      child: Row(
        spacing: 10.w(context),
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              onSubmitted: (_) => _handleSearch(),
              style: TextStyle(
                color: widget.textColor ?? Colors.white,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: TextStyle(
                  color: (widget.textColor ?? Colors.white).withValues(alpha:0.6),
                  fontSize: 16,
                ),
                filled: true,
                fillColor: widget.backgroundColor ?? Colors.black12,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                    color: widget.borderColor ?? Colors.grey.shade700,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                    color: widget.borderColor ?? Colors.grey.shade700,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                    color: widget.borderColor ?? Colors.blue,
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                prefixIcon: Icon(Icons.search, color: widget.iconColor ?? Colors.grey),
                suffixIcon: _showClearButton
                    ? IconButton(
                  icon: Icon(Icons.clear, color: widget.iconColor ?? Colors.grey, size: 20),
                  onPressed: () => _controller.clear(),
                )
                    : null,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: _handleSearch,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16.h(context),horizontal: 10.w(context)),
              backgroundColor: widget.borderColor ?? Colors.blue,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius - 2),
              ),
            ),
            child: const Text("Search"),
          ),
        ],
      ),
    );
  }
}
