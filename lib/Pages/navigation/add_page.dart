import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:farm_guide/services/product_service.dart';
import 'package:farm_guide/widgets/custom_dropdown_menu.dart';
import 'package:farm_guide/widgets/custom_text_form_feild.dart';
import 'package:farm_guide/widgets/large_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  // Form Key
  final _formKey = GlobalKey<FormState>();
  String? selectedCategory;
  File? _selectedImage;

  // Loading state
  bool _isLoading = false;

  // Text editing Controllers
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _productDescriptionController =
      TextEditingController();
  final TextEditingController _productPriceController = TextEditingController();

  final ProductService _productService = ProductService();

  /// Add Product Button
  Future<void> _addProduct() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an image')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await _productService.addProduct(
        productImage: _selectedImage!,
        productName: _productNameController.text.trim(),
        productCategory: selectedCategory ?? 'Uncategorized',
        productDescription: _productDescriptionController.text.trim(),
        productPrice: double.parse(_productPriceController.text),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product added successfully!')),
      );

      _formKey.currentState?.reset();
      _productNameController.clear();
      _productDescriptionController.clear();
      _productPriceController.clear();
      setState(() {
        _selectedImage = null;
        selectedCategory = null;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error adding product: $e')),
      );
      print("EROOR!!!!!!!!!: $e");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  /// Image Picker
  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick image: ${e.toString()}')),
      );

      print("ERROR ADDING PRODUCT !!!!!!!!!!: $e");
    }
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      backgroundColor: AppColors.green3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(
                  Icons.photo_library,
                  color: AppColors.green1,
                ),
                title: Text(
                  'Choose from Gallery',
                  style: TextStyle(
                    color: AppColors.green1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.camera_alt,
                  color: AppColors.green1,
                ),
                title: Text(
                  'Take a Photo',
                  style: TextStyle(
                    color: AppColors.green1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.green3,
        elevation: 0,
        title: Text(
          "Add",
          style: AppTextstyle.title1.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Image Picker Section
                  GestureDetector(
                    onTap: _showImagePickerOptions,
                    child: Container(
                      width: double.infinity,
                      height: 200,
                      decoration: BoxDecoration(
                        color: AppColors.green3,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.green1,
                          width: 1,
                        ),
                      ),
                      child: _selectedImage == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_a_photo,
                                  size: 50,
                                  color: AppColors.green1,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Add Product Image',
                                  style: AppTextstyle.body.copyWith(
                                    color: AppColors.green1,
                                  ),
                                ),
                              ],
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                _selectedImage!,
                                width: double.infinity,
                                height: 200,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (_selectedImage != null)
                    TextButton(
                      onPressed: _showImagePickerOptions,
                      child: Text(
                        'Change Image',
                        style: AppTextstyle.body.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),

                  /// Category
                  CustomDropdownMenu(
                    hintText: 'Category',
                    value: selectedCategory,
                    onChanged: (newValue) {
                      setState(() {
                        selectedCategory = newValue;
                      });
                    },
                  ),
                  const SizedBox(height: 30),

                  /// Product name
                  CustomTextFormField(
                    hintText: "Product Name",
                    controller: _productNameController,
                    keyboardType: TextInputType.text,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Please enter product name";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),

                  /// Product description
                  CustomTextFormField(
                    hintText: "Product Description",
                    controller: _productDescriptionController,
                    keyboardType: TextInputType.text,
                    maxLine: 3,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Please enter product description";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),

                  /// Product price
                  CustomTextFormField(
                    hintText: "Product Price (LKR)",
                    controller: _productPriceController,
                    keyboardType:
                        TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                    ],
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Please enter the product price";
                      }
                      if (double.tryParse(p0) == null) {
                        return "Please enter a valid number";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 40),
                  LargeButton(
                    text: "Add Product",
                    onPressed: _addProduct,
                    isLoading: _isLoading,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
