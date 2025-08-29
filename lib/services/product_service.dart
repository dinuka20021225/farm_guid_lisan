import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:farm_guide/models/product_model.dart';
import 'package:firebase_storage/firebase_storage.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> addProduct({
    required File productImage,
    required String productName,
    required String productCategory,
    required String productDescription,
    required double productPrice,
  }) async {
    try {
      if (productName.isEmpty) throw 'Product name cannot be empty';
      if (productPrice <= 0) throw 'Product price must be positive';

      String imageUrl = await _uploadProductImage(productImage);

      final category =
          productCategory.isNotEmpty ? productCategory : 'Uncategorized';

      ProductModel product = ProductModel(
        productId: '',
        productName: productName,
        productCategory: category,
        productDescription: productDescription,
        productPrice: productPrice,
        productImageUrl: imageUrl,
      );

      DocumentReference docRef = await _firestore
          .collection('products')
          .add(product.toJson()..remove('productId'));

      await docRef.update({'productId': docRef.id});
      return docRef.id;
    } on FirebaseException catch (e) {
      throw 'Firebase error: ${e.message}';
    } catch (e) {
      throw 'Failed to add product: $e';
    }
  }

  Future<String> _uploadProductImage(File imageFile) async {
    final uniqueId = DateTime.now().millisecondsSinceEpoch.toString();
    final ref = _storage.ref('product_images/$uniqueId.jpg');
    final snapshot = await ref.putFile(imageFile);
    return await snapshot.ref.getDownloadURL();
  }

  Future<List<ProductModel>> getProducts() async {
    final snapshot = await _firestore.collection('products').get();
    return snapshot.docs
        .map((doc) => ProductModel.fromJson(doc.data()))
        .toList();
  }
}
