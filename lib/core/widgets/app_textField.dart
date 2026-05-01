// import 'package:flutter/material.dart';
// import 'package:nti_project/core/constants/app_colors.dart';

// class AppTextField extends StatelessWidget {
//   final TextEditingController controller;
//   final String hint;
//   final int? maxLines;
//   final bool isBold;

//   const AppTextField({
//     super.key,
//     required this.controller,
//     required this.hint,
//     this.maxLines,
//     this.isBold = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.cardBorder),
//       ),
//       child: TextField(
//         controller: controller,
//         maxLines: maxLines,
//         style: TextStyle(
//           fontSize: 16,
//           fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//           color: AppColors.bodyText,
//         ),
//         decoration: InputDecoration(
//           hintText: hint,
//           hintStyle: const TextStyle(color: AppColors.greyText),
//           contentPadding: const EdgeInsets.all(20),
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
// }
