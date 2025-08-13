// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:percent_indicator/percent_indicator.dart';
// import 'package:vote_app/home/result/CandidateUtils.dart';
// import 'package:vote_app/home/result/chart_utils.dart';
// import 'package:vote_app/home/util/colors.dart';

// class SummaryTab extends StatelessWidget {
//   final Map<String, List<Map<String, dynamic>>> allVotes;
//   List<int> allVotess;
//   final int totalVotes;

//   SummaryTab({
//     Key? key,
//     required this.allVotes,
//     required this.allVotess,
//     required this.totalVotes,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final topCandidates = CandidateUtils.getTopCandidates(allVotes);

//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Total Votes Card
//           _buildTotalVotesCard(context),

//           const SizedBox(height: 20),

//           // Top Candidates Section
//           const Text(
//             'أفضل المرشحين',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 10),

//           // Top Candidates Grid
//           _buildTopCandidatesGrid(topCandidates),

//           const SizedBox(height: 20),

//           // Vote Distribution Chart
//           _buildVoteDistributionChart(),
//         ],
//       ),
//     );
//   }

//   Widget _buildTotalVotesCard(BuildContext context) {
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   'إجمالي الأصوات',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Theme.of(context).primaryColor.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     totalVotes.toString(),
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.primaryColor,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             LinearPercentIndicator(
//               lineHeight: 8.0,
//               percent: 1.0,
//               progressColor: AppColors.primaryColor,
//               backgroundColor: Colors.grey[300],
//               barRadius: const Radius.circular(4),
//               animation: true,
//               animationDuration: 1000,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTopCandidatesGrid(List<Map<String, dynamic>> topCandidates) {
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         childAspectRatio: 0.7,
//         crossAxisSpacing: 10,
//         mainAxisSpacing: 10,
//       ),
//       itemCount: topCandidates.length > 4 ? 4 : topCandidates.length,
//       itemBuilder: (context, index) {
//         final candidate = topCandidates[index];
//         final percentage = (candidate['votes'] / totalVotes) * 100;

//         return Card(
//           elevation: 3,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // CircleAvatar(
//                 //   radius: 40,
//                 //   backgroundImage: ImageUtils.getCandidateImage(candidate),
//                 // ),
//                 const SizedBox(height: 8),
//                 Text(
//                   candidate['name'],
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                   textAlign: TextAlign.center,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   candidate['listName'],
//                   style: TextStyle(color: Colors.grey[600], fontSize: 12),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 8),
//                 CircularPercentIndicator(
//                   radius: 30.0,
//                   lineWidth: 5.0,
//                   percent: percentage / 100,
//                   center: Text(
//                     '${percentage.toStringAsFixed(1)}%',
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 12,
//                     ),
//                   ),
//                   progressColor: ChartUtils.getColorForRank(index),
//                   backgroundColor: Colors.grey[300]!,
//                   animation: true,
//                   animationDuration: 1500,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildVoteDistributionChart() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'توزيع الأصوات حسب القوائم',
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 10),
//         Card(
//           elevation: 4,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: SizedBox(
//               height: 200,
//               child: PieChart(
//                 PieChartData(
//                   sections: ChartUtils.generatePieChartSections(
//                     allVotess,
//                     totalVotes,
//                   ),
//                   centerSpaceRadius: 40,
//                   sectionsSpace: 2,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
