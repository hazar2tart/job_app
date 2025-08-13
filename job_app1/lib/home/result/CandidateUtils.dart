// // File: lib/results/utils/candidate_utils.dart
// import 'package:flutter/material.dart';

// class CandidateUtils {
//   // Method to get top candidates
//   static List<Map<String, dynamic>> getTopCandidates(
//     Map<String, List<Map<String, dynamic>>> allVotes,
//   ) {
//     final allCandidates = <Map<String, dynamic>>[];

//     allVotes.forEach((listName, candidates) {
//       candidates.forEach((candidate) {
//         allCandidates.add({...candidate, 'listName': listName});
//       });
//     });

//     // Sort by votes (descending)
//     allCandidates.sort(
//       (a, b) => (b['votes'] as int).compareTo(a['votes'] as int),
//     );

//     return allCandidates;
//   }
// }
