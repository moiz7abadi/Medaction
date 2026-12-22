import 'package:flutter/material.dart';
import 'package:project/models/Med_constructer.dart';
import 'package:project/Servies/data_base_servies.dart';

class MedProvider with ChangeNotifier {
  List<MedConstructer> _medications = [];
  MedProvider() {
    _loadMedications();
  }
  List<MedConstructer> get medications => _medications;
  Future<void> _loadMedications() async {
    _medications = await DataBaseServies.getMedications();
    notifyListeners();
  }

  Future<void> addMedication(MedConstructer medication) async {
    int id = await DataBaseServies.insertMedication(medication);
    medication.id = id;
    _medications.add(medication);
    notifyListeners();
  }

  Future<void> removeMedication(MedConstructer medication) async {
    if (medication.id == null) {
      throw Exception('Cannot delete medication with null ID.');
    }
    await DataBaseServies.deleteMedication(medication.id!);
    _medications.removeWhere((med) => med.id == medication.id);
    notifyListeners();
  }
}
