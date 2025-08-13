// import 'package:flutter/material.dart';
// import 'package:vote_app/home/result/CandidateUtils.dart';
// import 'package:vote_app/home/result/ResultsDialogs.dart';
// import 'package:vote_app/home/result/chart_utils.dart';
// import 'package:vote_app/home/util/colors.dart';

// class CandidatesTab extends StatefulWidget {
//   final Map<String, List<Map<String, dynamic>>> allVotes;

//   const CandidatesTab({Key? key, required this.allVotes}) : super(key: key);

//   @override
//   State<CandidatesTab> createState() => _CandidatesTabState();
// }

// class _CandidatesTabState extends State<CandidatesTab> {
//   List<Map<String, dynamic>> _allCandidates = [];
//   List<Map<String, dynamic>> _filteredCandidates = [];
//   final TextEditingController _searchController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     _allCandidates = CandidateUtils.getTopCandidates(widget.allVotes);
//     _filteredCandidates = List.from(_allCandidates);

//     _searchController.addListener(_filterCandidates);
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   void _filterCandidates() {
//     final query = _searchController.text.toLowerCase();

//     setState(() {
//       if (query.isEmpty) {
//         _filteredCandidates = List.from(_allCandidates);
//       } else {
//         _filteredCandidates =
//             _allCandidates
//                 .where(
//                   (candidate) => candidate['name']
//                       .toString()
//                       .toLowerCase()
//                       .contains(query),
//                 )
//                 .toList();
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Search bar
//         Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: TextField(
//             controller: _searchController,
//             decoration: InputDecoration(
//               hintText: 'بحث عن مرشح...',
//               prefixIcon: const Icon(Icons.search),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide.none,
//               ),
//               filled: true,
//               fillColor: Colors.grey[200],
//               contentPadding: const EdgeInsets.symmetric(vertical: 0),
//             ),
//           ),
//         ),

//         // List of candidates
//         Expanded(
//           child: ListView.builder(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             itemCount: _filteredCandidates.length,
//             itemBuilder: (context, index) {
//               final candidate = _filteredCandidates[index];
//               final rank = _allCandidates.indexOf(candidate) + 1;

//               return Card(
//                 margin: const EdgeInsets.only(bottom: 8),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: ListTile(
//                   contentPadding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 8,
//                   ),
//                   leading: Stack(
//                     children: [
//                       // CircleAvatar(
//                       //   radius: 24,
//                       //   backgroundImage: ImageUtils.getCandidateImage(candidate),
//                       // ),
//                       if (rank <= 3)
//                         Positioned(
//                           right: 0,
//                           bottom: 0,
//                           child: Container(
//                             width: 20,
//                             height: 20,
//                             decoration: BoxDecoration(
//                               color: ChartUtils.getColorForRank(rank - 1),
//                               shape: BoxShape.circle,
//                               border: Border.all(color: Colors.white, width: 2),
//                             ),
//                             child: Center(
//                               child: Text(
//                                 rank.toString(),
//                                 style: const TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 10,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                   title: Text(
//                     candidate['name'],
//                     style: const TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   subtitle: Text(
//                     '${candidate['listName']} | ${candidate['jobTitle'] ?? ''}',
//                     style: TextStyle(color: Colors.grey[600]),
//                   ),
//                   trailing: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Text(
//                         'أصوات: ${candidate['votes']}',
//                         style: TextStyle(
//                           color: AppColors.primaryColor,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         'المركز: $rank',
//                         style: TextStyle(color: Colors.grey[600], fontSize: 12),
//                       ),
//                     ],
//                   ),
//                   onTap: () {
//                     ResultsDialogs.showCandidateDetails(context, candidate);
//                   },
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
