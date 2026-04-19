import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/ambience.dart';

part 'ambience_repository.g.dart';

class AmbienceRepository {
  Future<List<Ambience>> getAmbiences() async {
    final String response = await rootBundle.loadString('assets/data/ambiences.json');
    final List<dynamic> data = json.decode(response);
    return data.map((e) => Ambience.fromJson(e)).toList();
  }
}

@riverpod
AmbienceRepository ambienceRepository(AmbienceRepositoryRef ref) {
  return AmbienceRepository();
}
