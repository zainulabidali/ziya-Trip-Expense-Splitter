import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/trip.dart';

class TripProvider with ChangeNotifier {
  final String _boxName = "tripsBox";

  List<Trip> _trips = [];
  List<Trip> get trips => _trips;

  Future<void> loadTrips() async {
    final box = await Hive.openBox<Trip>(_boxName);
    _trips = box.values.toList();
    notifyListeners();
  }

  Future<void> addTrip(Trip trip) async {
    final box = await Hive.openBox<Trip>(_boxName);
    await box.put(trip.id, trip);
    _trips = box.values.toList();
    notifyListeners();
  }

  Future<void> updateTrip(Trip trip) async {
    final box = await Hive.openBox<Trip>(_boxName);
    await box.put(trip.id, trip);
    _trips = box.values.toList();
    notifyListeners();
  }

  Future<void> deleteTrip(String id) async {
    final box = await Hive.openBox<Trip>(_boxName);
    await box.delete(id);
    _trips = box.values.toList();
    notifyListeners();
  }
}
