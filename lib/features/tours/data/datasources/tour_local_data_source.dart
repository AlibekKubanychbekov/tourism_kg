import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:tourism_kg/features/tours/data/models/tour_model.dart';

abstract class TourLocalDataSource {
  Future<List<TourModel>> fetchTours();
}

class TourLocalDataSourceImpl implements TourLocalDataSource {
  TourLocalDataSourceImpl();

  @override
  Future<List<TourModel>> fetchTours() async {
    final response = await rootBundle.loadString('assets/api/tourism_api.json');
    final jsonList = json.decode(response) as List<dynamic>;
    return jsonList
        .map((json) => TourModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
