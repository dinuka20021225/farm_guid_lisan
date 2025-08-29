import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:flutter/material.dart';

class LargeButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  const LargeButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.green1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: isLoading
            ? CircularProgressIndicator(
                color: AppColors.green1,
              )
            : Text(
                text,
                style: AppTextstyle.title2.copyWith(
                  color: AppColors.white,
                  fontSize: 20,
                ),
              ),
      ),
    );
  }
}
