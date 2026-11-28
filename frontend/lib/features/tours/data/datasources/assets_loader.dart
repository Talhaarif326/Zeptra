import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:frontend/features/tours/data/models/tour_model.dart';

// Read bundled demo tours until the app is connected to the backend.
class AssetsLoader {
  static Future<List<TourModel>> loadJson() async {
    // This asset contains a top-level list, not an API response envelope.
    final jsonString = await rootBundle.loadString('assets/sample_data.json');
    final jsonList = json.decode(jsonString) as List<dynamic>;
    // Convert each JSON object into the typed model consumed by the UI.
    // Loading and parsing failures propagate to the caller.
    final tours = jsonList
        .map((tour) => TourModel.fromJson(tour as Map<String, dynamic>))
        .toList();
    return tours;
  }
}
