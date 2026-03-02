import 'package:flutter/material.dart';

class GoogleSearchBar extends StatefulWidget {
  const GoogleSearchBar({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  State<GoogleSearchBar> createState() => _GoogleSearchBarState();
}

class _GoogleSearchBarState extends State<GoogleSearchBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F4),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.transparent),
      ),
      child: TextField(
        controller: _controller,
        onChanged: widget.onChanged,
        style: const TextStyle(fontSize: 15, color: Color(0xFF202124)),
        decoration: InputDecoration(
          hintText: 'Cari kantor Google...',
          hintStyle: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 15),
          prefixIcon: const Icon(
            Icons.search,
            color: Color(0xFF5F6368),
            size: 22,
          ),
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(
                    Icons.close,
                    size: 18,
                    color: Color(0xFF5F6368),
                  ),
                  onPressed: () {
                    setState(() {
                      _controller.clear();
                      widget.onChanged('');
                    });
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
        onTap: () => setState(() {}),
      ),
    );
  }
}
