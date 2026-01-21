import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchTextField extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClearPressed;
  final String hintText;

  const SearchTextField({
    super.key,
    this.controller,
    this.onChanged,
    this.onClearPressed,
    this.hintText = 'TV shows, movies and more',
  });

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  late TextEditingController _controller;

  @override
  void initState() {
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(() {
      setState(() {});
    });
    super.initState();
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
      height: 52.sp,
      child: TextField(
        style: Theme.of(context).textTheme.bodyMedium,
        controller: _controller,
        onChanged: widget.onChanged,
        decoration: InputDecoration(
          
          fillColor: Color(0xFFF2F2F6),
          filled: true,

          // Hint text
          hintText: widget.hintText,
          hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.grey[400],
          ),

          // Border styling
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.sp),
            borderSide: BorderSide(
              color: Color(0xFFEFEFEF),
              width: 1.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.sp),
            borderSide: BorderSide(
              color: Color(0xFFEFEFEF),
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.sp),
            borderSide: BorderSide(
              color: Color(0xFFEFEFEF),
              width: 1.5,
            ),
          ),

          // Leading search icon
          prefixIcon: Icon(
            Icons.search,
            color: Colors.grey[500],
          ),

          // Trailing clear icon
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.close,
                    color: Colors.grey[500],
                  ),
                  onPressed: () {
                    _controller.clear();
                    widget.onClearPressed?.call();
                    setState(() {});
                  },
                )
              : null,

          // Content padding
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.sp,
            vertical: 0,
          ),
        ),
      ),
    );
  }
}
