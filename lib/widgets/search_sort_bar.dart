import 'package:flutter/material.dart';

enum SortOption { none, priceLowHigh, priceHighLow }

class SearchSortBar extends StatelessWidget {
  final ValueChanged<String> onSearchChanged;
  final SortOption sort;
  final ValueChanged<SortOption> onSortChanged;
  final bool showSort;

  const SearchSortBar({
    super.key,
    required this.onSearchChanged,
    required this.sort,
    required this.onSortChanged,
    this.showSort = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: onSearchChanged,
            decoration: InputDecoration(
              hintText: 'search product...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.red),
              ),
            ),
          ),
        ),
        if (showSort) ...[
          const SizedBox(width: 8),
          PopupMenuButton<SortOption>(
            initialValue: sort,
            onSelected: onSortChanged,
            icon: Icon(
              Icons.sort,
              color: sort == SortOption.none ? Colors.grey : Colors.red,
            ),
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: SortOption.none,
                child: Text('Default'),
              ),
              PopupMenuItem(
                value: SortOption.priceLowHigh,
                child: Text('Price: Low → high'),
              ),
              PopupMenuItem(
                value: SortOption.priceHighLow,
                child: Text('Price: high → Low'),
              ),
            ],
          ),
        ],
      ],
    );
  }
}