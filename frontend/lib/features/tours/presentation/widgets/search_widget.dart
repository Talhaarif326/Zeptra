import 'package:flutter/material.dart';

class SearchWidget {
  static Widget searchWidget(BuildContext context) {
    return SearchAnchor(
      isFullScreen: false,
      builder: (context, controller) {
        return IconButton(
          onPressed: () {
            controller.openView();
          },
          icon: Icon(Icons.search),
        );
      },
      suggestionsBuilder: (context, controller) {
        final query = controller.text.trim().toLowerCase();
        // Suggestions are local examples; this widget does not query the tour API.
        final suggestions = ['Swat', 'Hunza', 'Skardu', 'Naran', 'Murree'];
        if (query.isEmpty) {
          const [];
        }
        final matched = suggestions
            .where((tour) => tour.toLowerCase().contains(query))
            .map(
              (tour) => ListTile(
                title: Text(tour),
                onTap: () => controller.closeView(tour),
              ),
            );
        return [
          ListTile(
            leading: Icon(Icons.search),
            title: Text('Search for $query'),
            onTap: () {
              controller.closeView(query);
            },
          ),
          ...matched,
        ];
      },
      viewOnSubmitted: (query) {
        if (query.isNotEmpty) {
          return;
        }
        Navigator.pop(context);
      },
    );
  }
}
