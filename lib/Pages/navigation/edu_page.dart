import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:farm_guide/models/education_model.dart';
import 'package:farm_guide/services/edu_service.dart';
import 'package:farm_guide/widgets/custom_text_form_feild.dart';
import 'package:farm_guide/widgets/edu_card.dart';
import 'package:flutter/material.dart';

class EduPage extends StatefulWidget {
  const EduPage({super.key});

  @override
  State<EduPage> createState() => _EduPageState();
}

class _EduPageState extends State<EduPage> {
  final EduService _eduService = EduService();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // Delete button
  Future<void> _deleteEduPost({required String documentId}) async {
    try {
      await EduService().deleteEducation(documentId);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Education Post delete sucessfully!')),
      );
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Education Post adding error: $error')),
      );
    }
  }

  void _showAddDialog() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Education Content'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextFormField(
              hintText: "Title",
              controller: _titleController,
              keyboardType: TextInputType.text,
            ),
            const SizedBox(height: 10),
            CustomTextFormField(
              hintText: "Description",
              controller: _descriptionController,
              keyboardType: TextInputType.text,
              maxLine: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: AppColors.green1,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green1,
            ),
            onPressed: () async {
              if (_titleController.text.isNotEmpty &&
                  _descriptionController.text.isNotEmpty) {
                final education = EducationModel(
                  eduId: DateTime.now().millisecondsSinceEpoch.toString(),
                  eduTitle: _titleController.text,
                  eduDescription: _descriptionController.text,
                );

                await _eduService.addEducation(education);
                _titleController.clear();
                _descriptionController.clear();
                Navigator.pop(context);
              }
            },
            child: const Text(
              'Add',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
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
          "Education",
          style: AppTextstyle.title1.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.green1,
        onPressed: _showAddDialog,
        child: Icon(
          Icons.add,
          color: AppColors.white,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(15),
            child: StreamBuilder<List<EducationModel>>(
              stream: _eduService.getEducations(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final educations = snapshot.data ?? [];

                if (educations.isEmpty) {
                  return Center(
                    child: Text(
                      'No education content yet',
                      style: AppTextstyle.body.copyWith(color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: educations.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return _buildEducationCard(
                      educations[index],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEducationCard(EducationModel education) {
    return EduCard(
      education: education,
      deleteEduPost: ({required String documentId}) async {
        await _deleteEduPost(documentId: documentId);
      },
    );
  }
}
