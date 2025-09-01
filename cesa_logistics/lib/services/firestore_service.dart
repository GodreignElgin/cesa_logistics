import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/vehicle_data.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<VehicleData>> getVehicles() async {
    try {
      final QuerySnapshot snapshot = await _firestore.collection('vehicles').get();
      return snapshot.docs.map((doc) {
        return VehicleData.fromFirestore(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      print('Error fetching vehicles: $e');
      return [];
    }
  }
}