import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:farm_guide/models/education_model.dart';
import 'package:flutter/material.dart';

class EduCard extends StatelessWidget {
  final EducationModel education;
  final Future<void> Function({required String documentId})? deleteEduPost;

  const EduCard({
    super.key,
    required this.education,
    this.deleteEduPost, // Optional (null means no delete button)
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      margin: const EdgeInsets.only(bottom: 20),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              education.eduTitle.toUpperCase(),
              style: AppTextstyle.title2.copyWith(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              education.eduDescription,
              style: AppTextstyle.body.copyWith(
                color: Colors.grey[700],
              ),
            ),
            // Only show delete button if deleteEduPost is provided
            if (deleteEduPost != null && education.docId != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {
                      // Show confirmation dialog before deleting
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Delete Education Post'),
                          content: const Text(
                              'Are you sure you want to delete this post?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                'Cancel',
                                style: TextStyle(color: AppColors.green1),
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.green1,
                              ),
                              onPressed: () async {
                                Navigator.pop(context); // Close the dialog
                                await deleteEduPost!(
                                    documentId: education.docId!);
                              },
                              child: Text(
                                'Delete',
                                style: TextStyle(color: AppColors.white),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: Row(
                      children: [
                        Icon(Icons.delete, color: Colors.red),
                        Text("        "),
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
