import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/vehicle.dart';

class ApiService {
  static const String baseUrl =
      'https://dflmsdfk.es/api'; // Use your LAN IP for emulator

  static Future<List<Vehicle>> fetchVehicles() async {
    final response = await http.get(Uri.parse('$baseUrl/vehicles'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((v) => Vehicle.fromJson(v)).toList();
    } else {
      throw Exception('Failed to load vehicles');
    }
  }
}
