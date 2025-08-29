import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:farm_guide/models/education_model.dart';

class EduService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'education';

  // Add new education item
  Future<void> addEducation(EducationModel education) async {
    await _firestore.collection(_collectionName).add(education.toJson());
  }

  // Get all education items
  Stream<List<EducationModel>> getEducations() {
    return _firestore.collection(_collectionName).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return EducationModel.fromJson(doc.data(), docId: doc.id);
      }).toList();
    });
  }

  // Delete education item by document ID
  Future<void> deleteEducation(String documentId) async {
    await _firestore.collection(_collectionName).doc(documentId).delete();
  }
}
