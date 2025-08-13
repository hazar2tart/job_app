// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';

// class ChartUtils {
//   // Generate sections for PieChart from vote data
//   static List<PieChartSectionData> generatePieChartSections(
//     List<int> allVotes,
//     int totalVotes,
//   ) {
//     return List.generate(allVotes.length, (index) {
//       final voteCount = allVotes[index];
//       final double percentage =
//           totalVotes == 0 ? 0 : voteCount / totalVotes * 100;

//       return PieChartSectionData(
//         color: getColorForRank(index),
//         value: voteCount.toDouble(),
//         title: '${percentage.toStringAsFixed(1)}%',
//         radius: 50,
//         titleStyle: const TextStyle(
//           fontSize: 14,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       );
//     });
//   }

//   // Return color based on rank
//   static Color getColorForRank(int rank) {
//     const List<Color> rankColors = [
//       Colors.blue,
//       Colors.green,
//       Colors.orange,
//       Colors.purple,
//       Colors.red,
//       Colors.brown,
//       Colors.pink,
//       Colors.cyan,
//       Colors.teal,
//       Colors.amber,
//     ];

//     if (rank < rankColors.length) {
//       return rankColors[rank];
//     } else {
//       // Generate a consistent fallback color
//       return Colors.grey.shade400;
//     }
//   }
// }
