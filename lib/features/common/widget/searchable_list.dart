import 'package:flutter/material.dart';
import 'package:omni_notes/core/config/resources.dart';

/// A search box above a list, shared by notes, tasks and reminders.
class SearchableList extends StatefulWidget {
  const SearchableList({
    super.key,
    required this.query,
    required this.onSearch,
    required this.total,
    required this.emptyText,
    required this.itemCount,
    required this.itemBuilder,
  });

  final String query;
  final ValueChanged<String> onSearch;

  /// Number of items before searching; the list scrolls down when it grows.
  final int total;
  final String emptyText;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  @override
  State<SearchableList> createState() => _SearchableListState();
}

class _SearchableListState extends State<SearchableList> {
  late final _search = TextEditingController(text: widget.query);
  final _scroll = ScrollController();

  @override
  void didUpdateWidget(SearchableList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.query != _search.text) _search.text = widget.query;
    if (widget.total == oldWidget.total + 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_scroll.hasClients) return;
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(seconds: 1),
          curve: Curves.easeInOut,
        );
      });
    }
  }

  @override
  void dispose() {
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _search,
          onChanged: widget.onSearch,
          textAlign: TextAlign.center,
          decoration: InputDecoration(
            hintText: 'SEARCH',
            hintStyle: TextStyle(
              color: Colors.white.withValues(alpha: .6),
              letterSpacing: 5,
            ),
            border: InputBorder.none,
          ),
          style: const TextStyle(
            color: Resources.primaryTextColor,
            fontSize: 15,
            fontFamily: 'Inria Sans',
          ),
          cursorColor: const Color.fromARGB(255, 201, 201, 201),
        ),
        Expanded(
          child: widget.total == 0
              ? Center(
                  child: Text(
                    widget.emptyText,
                    style: const TextStyle(
                      color: Resources.tertiaryTextColor,
                      fontSize: 15,
                      fontFamily: 'Inria Sans',
                    ),
                  ),
                )
              : ListView.builder(
                  controller: _scroll,
                  physics: const ScrollPhysics(parent: BouncingScrollPhysics()),
                  padding: EdgeInsets.zero,
                  itemCount: widget.itemCount,
                  itemBuilder: widget.itemBuilder,
                ),
        ),
      ],
    );
  }
}
