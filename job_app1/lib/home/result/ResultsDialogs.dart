// import 'package:flutter/material.dart';
// import 'package:vote_app/home/util/colors.dart';

// class ResultsDialogs {
//   // Method to show candidate details
//   static void showCandidateDetails(
//     BuildContext context,
//     Map<String, dynamic> candidateData,
//   ) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return DraggableScrollableSheet(
//           initialChildSize: 0.6,
//           maxChildSize: 0.9,
//           minChildSize: 0.5,
//           expand: false,
//           builder: (context, scrollController) {
//             return SingleChildScrollView(a
//               controller: scrollController,
//               child: Padding(
//                 padding: const EdgeInsets.all(24.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       height: 5,
//                       width: 40,
//                       margin: const EdgeInsets.only(bottom: 20),
//                       decoration: BoxDecoration(
//                         color: Colors.grey[300],
//                         borderRadius: BorderRadius.circular(2.5),
//                       ),
//                     ),
//                     // CircleAvatar(
//                     //   backgroundImage: ImageUtils.getCandidateImage(candidateData),
//                     //   radius: 50,
//                     // ),
//                     const SizedBox(height: 20),
//                     Text(
//                       candidateData['name'],
//                       style: const TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                     Text(
//                       candidateData['jobTitle'] ?? '',
//                       style: TextStyle(color: Colors.grey[600], fontSize: 16),
//                       textAlign: TextAlign.center,
//                     ),
//                     const SizedBox(height: 10),
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 12,
//                         vertical: 6,
//                       ),
//                       decoration: BoxDecoration(
//                         color: Colors.blue[100],
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Text(
//                         'ينتمي إلى لائحة: ${candidateData['listName'] ?? ''}',
//                         style: const TextStyle(color: AppColors.primaryColor),
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 20,
//                             vertical: 10,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.green[100],
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Column(
//                             children: [
//                               Text(
//                                 '${candidateData['votes'] ?? 0}',
//                                 style: const TextStyle(
//                                   color: Colors.green,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 20,
//                                 ),
//                               ),
//                               const Text(
//                                 'أصوات',
//                                 style: TextStyle(color: Colors.green),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 20),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 20,
//                             vertical: 10,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.orange[100],
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Column(
//                             children: [
//                               const Text(
//                                 '5',
//                                 style: TextStyle(
//                                   color: Colors.orange,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 20,
//                                 ),
//                               ),
//                               const Text(
//                                 'المركز',
//                                 style: TextStyle(color: Colors.orange),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 30),
//                     const Align(
//                       alignment: Alignment.centerRight,
//                       child: Text(
//                         "السيرة الذاتية:",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       candidateData['cv'] ?? 'لا توجد معلومات متاحة.',
//                       textAlign: TextAlign.right,
//                     ),
//                     const SizedBox(height: 20),
//                     const Align(
//                       alignment: Alignment.centerRight,
//                       child: Text(
//                         "ما سيفعله للبلد:",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       candidateData['plan'] ?? 'لا توجد معلومات متاحة.',
//                       textAlign: TextAlign.right,
//                     ),
//                     const SizedBox(height: 30),
//                     ElevatedButton.icon(
//                       icon: const Icon(Icons.how_to_vote),
//                       label: const Text("صوّت للمرشح"),
//                       style: ElevatedButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 24,
//                           vertical: 12,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       onPressed: () {
//                         // Handle vote here
//                         Navigator.pop(context);
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text("تم التصويت للمرشح")),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   // Method to show share dialog
//   static void showShareDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('مشاركة النتائج'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Text('قم بمشاركة نتائج التصويت مع الآخرين'),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   _buildShareOption(
//                     context,
//                     Icons.call,
//                     'واتساب',
//                     Colors.green,
//                   ),
//                   _buildShareOption(
//                     context,
//                     Icons.facebook,
//                     'فيسبوك',
//                     Colors.blue,
//                   ),
//                   _buildShareOption(
//                     context,
//                     Icons.telegram,
//                     'تلغرام',
//                     Colors.blue[300]!,
//                   ),
//                   _buildShareOption(
//                     context,
//                     Icons.link,
//                     'نسخ الرابط',
//                     Colors.grey,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('إلغاء'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // Helper method to build share option
//   static Widget _buildShareOption(
//     BuildContext context,
//     IconData icon,
//     String label,
//     Color color,
//   ) {
//     return InkWell(
//       onTap: () {
//         Navigator.pop(context);
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('تم مشاركة النتائج عبر $label')));
//       },
//       child: Column(
//         children: [
//           CircleAvatar(
//             backgroundColor: color.withOpacity(0.2),
//             child: Icon(icon, color: color),
//           ),
//           const SizedBox(height: 5),
//           Text(label, style: const TextStyle(fontSize: 12)),
//         ],
//       ),
//     );
//   }
// }
