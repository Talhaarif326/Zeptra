import 'package:flutter/material.dart';

class SortBy {
  static Widget sortBy(BuildContext context) {
    return PopupMenuButton(
      itemBuilder: (BuildContext context) {
        return [
          PopupMenuItem(
            value: 'name',
            onTap: () {
              // this will be latter implemented via bloc
            },
            child: Text('Name'),
          ),
          PopupMenuItem(
            value: 'price',
            onTap: () {
              // this will be latter implemented via bloc
            },
            child: Text('Price'),
          ),
          PopupMenuItem(
            value: 'Difficulty',
            onTap: () {
              // this will be latter implemented via bloc
            },
            child: Text('Difficulty'),
          ),
        ];
      },
    );
  }
}
