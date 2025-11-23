import 'package:flutter/material.dart';

class SearchWidget extends StatefulWidget {
  final Function(String) onSearch;
  final Function onClear;

  const SearchWidget({
    Key? key,
    required this.onSearch,
    required this.onClear,
  }) : super(key: key);

  @override
  _SearchWidgetState createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  final TextEditingController _controller = TextEditingController();
  bool _hasSearch = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Search by date (YYYY-MM-DD)',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                suffixIcon: _hasSearch
                    ? IconButton(
                  icon: Icon(Icons.clear),
                  onPressed: _clearSearch,
                )
                    : null,
              ),
              onChanged: (value) {
                if (value.isNotEmpty) {
                  setState(() {
                    _hasSearch = true;
                  });
                  widget.onSearch(value);
                } else {
                  _clearSearch();
                }
              },
            ),
          ),
          if (_hasSearch) ...[
            SizedBox(width: 8),
            ElevatedButton(
              onPressed: _clearSearch,
              child: Text('Clear'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {
      _hasSearch = false;
    });
    widget.onClear();
  }
}