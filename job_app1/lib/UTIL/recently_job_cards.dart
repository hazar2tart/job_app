// import 'package:flutter/material.dart';

// class RecentlyJobCards extends StatelessWidget {
//   final String companyName;
//   final String jobTile;
//   final String logoImagePath;
//   final int hourlyRate;
//   const RecentlyJobCards({
//     super.key,
//     required this.companyName,
//     required this.hourlyRate,
//     required this.jobTile,
//     required this.logoImagePath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12.0),
//       child: Container(
//         padding: EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: Colors.grey[200],
//           border: Border.all(color: Colors.white),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Row(
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Container(
//                     height: 50,
//                     padding: EdgeInsets.all(15),
//                     color: Colors.grey,
//                     child: Image.asset(logoImagePath),
//                   ),
//                 ),

//                 SizedBox(width: 10),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       jobTile,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                       ),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       companyName,
//                       style: TextStyle(color: Colors.grey[600]),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             Text('\$' + hourlyRate.toString()),
//           ],
//         ),
//       ),
//     );
//   }
// }
