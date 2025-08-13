// import 'package:flutter/material.dart';
// import 'package:percent_indicator/percent_indicator.dart';
// import 'package:vote_app/home/result/ResultsDialogs.dart';
// import 'package:vote_app/home/util/colors.dart';

// class ListsTab extends StatelessWidget {
//   final Map<String, List<Map<String, dynamic>>> allVotes;

//   const ListsTab({Key? key, required this.allVotes}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       padding: const EdgeInsets.all(16.0),
//       itemCount: allVotes.entries.length,
//       itemBuilder: (context, index) {
//         final entry = allVotes.entries.elementAt(index);
//         final listName = entry.key;
//         final candidates = entry.value;

//         // Calculate list total votes
//         int listTotalVotes = 0;
//         candidates.forEach((candidate) {
//           listTotalVotes += candidate['votes'] as int;
//         });

//         return Card(
//           margin: const EdgeInsets.only(bottom: 16),
//           elevation: 3,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: ExpansionTile(
//             title: Row(
//               children: [
//                 // CircleAvatar(
//                 //   radius: 20,
//                 //   backgroundImage: ImageUtils.getListLogo(listName),
//                 // ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         listName,
//                         style: const TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       Text(
//                         'إجمالي الأصوات: $listTotalVotes',
//                         style: TextStyle(color: Colors.grey[600], fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             children: [
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 8,
//                 ),
//                 child: LinearPercentIndicator(
//                   lineHeight: 8.0,
//                   percent: candidates.isEmpty ? 0 : 1.0,
//                   progressColor: AppColors.primaryColor,
//                   backgroundColor: Colors.grey[300],
//                   barRadius: const Radius.circular(4),
//                   animation: true,
//                 ),
//               ),
//               const Divider(height: 1),
//               ...candidates.map((candidateData) {
//                 final candidateName = candidateData['name'];
//                 final votes = candidateData['votes'];

//                 return ListTile(
//                   // leading: CircleAvatar(
//                   //   backgroundImage: ImageUtils.getCandidateImage(candidateData),
//                   // ),
//                   title: Text(candidateName),
//                   subtitle: Text(candidateData['jobTitle'] ?? ''),
//                   trailing: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 6,
//                     ),
//                     decoration: BoxDecoration(
//                       color: AppColors.primaryColor.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       'أصوات: $votes',
//                       style: TextStyle(
//                         color: AppColors.primaryColor,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                   onTap: () {
//                     ResultsDialogs.showCandidateDetails(context, candidateData);
//                   },
//                 );
//               }).toList(),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
