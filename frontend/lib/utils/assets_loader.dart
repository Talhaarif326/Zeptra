import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:frontend/core/models/tour_model.dart';

class AssetsLoader {
  static Future<List<TourModel>> loadJson() async {
    final jsonString = await rootBundle.loadString('assets/sample_data.json');
    final jsonList = json.decode(jsonString) as List<dynamic>;
    final tours = jsonList
        .map((tour) => TourModel.fromJson(tour as Map<String, dynamic>))
        .toList();
    return tours;
  }
}
