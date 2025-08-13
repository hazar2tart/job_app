// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:vote_app/home/model/candidate.dart';
// import 'package:vote_app/home/provider/voteprovider.dart';
// import 'package:vote_app/home/result.dart';
// import 'package:vote_app/home/util/candate_grid.dart';

// class HomePage extends StatelessWidget {
//   final List<VoteList> sampleLists = [
//     VoteList(
//       name: 'لائحة النسيج',
//       logoPath: 'lib/images/uber.png',
//       goals: ['دعم الرياضة', 'تحسين التعليم', 'تطوير البنية التحتية'],
//       candidates: List.generate(
//         22,
//         (index) => Candidate(
//           name: 'مرشح ${index + 1}',
//           jobTitle: 'وظيفة ${index + 1}',
//           imagePath: 'lib/images/person.png',
//           cv: 'سيرة ذاتية للمرشح ${index + 1}',
//           plan: 'خطة العمل للمرشح ${index + 1}',
//         ),
//       ),
//     ),
//     // يمكنك إضافة لوائح أخرى هنا
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => VoteProvider()..initializeData(sampleLists),
//       child: Scaffold(
//         appBar: AppBar(
//           title: Consumer<VoteProvider>(
//             builder: (context, provider, _) => Text(
//               provider.selectedList?.name ?? 'اختر لائحة',
//               textAlign: TextAlign.center,
//             ),
//           ),
//           actions: [
//             IconButton(
//               icon: Icon(Icons.how_to_vote),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => ResultsPage()),
//                 );
//               },
//             ),
//           ],
//         ),
//         body: Consumer<VoteProvider>(
//           builder: (context, provider, _) {
//             if (provider.selectedList == null) {
//               return ListView.builder(
//                 itemCount: provider.voteLists.length,
//                 itemBuilder: (context, index) {
//                   final list = provider.voteLists[index];
//                   return ListTile(
//                     leading: Image.asset(list.logoPath),
//                     title: Text(list.name),
//                     onTap: () {
//                       provider.selectList(list);
//                     },
//                   );
//                 },
//               );
//             } else {
//               final list = provider.selectedList!;
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       ElevatedButton(
//                         onPressed: provider.isListVoted
//                             ? null
//                             : () {
//                                 provider.voteForList();
//                               },
//                         child: Text(provider.isListVoted ? 'تم التصويت' : 'تصويت للائحة'),
//                       ),
//                       SizedBox(width: 10),
//                       ElevatedButton(
//                         onPressed: provider.isListVoted
//                             ? null
//                             : () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (_) => CandidateGrid()),
//                                 );
//                               },
//                         child: Text('تصويت لأشخاص محددين'),
//                       ),
//                     ],
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Text(
//                       'أهداف اللائحة:',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                   ...list.goals.map((goal) => Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                         child: Text('- $goal'),
//                       )),
//                 ],
//               );
//             }
//           },
//         ),
//       ),
//     );
//   }
// }
