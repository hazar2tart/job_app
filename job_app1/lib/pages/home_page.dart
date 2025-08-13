// import 'package:flutter/material.dart';
// import 'package:job_app1/UTIL/job_card.dart';
// import 'package:job_app1/UTIL/recently_job_cards.dart';
// import 'package:job_app1/home/provider/RecentlyJobCards.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   final List jobsForYou = [
//     ['Uver', 'UI Designer ', 'lib/images/uber.png', 45],
//     ['Google', 'Product Dev ', 'lib/images/google.png', 95],
//     ['Appele', 'Software Eng ', 'lib/images/apple.png', 85],
//   ];
//   final List recentJobs = [
//     ['Nike', 'UI Designer ', 'lib/images/nike.png', 45],
//     ['Google', 'Product Dev ', 'lib/images/google.png', 95],
//     ['Appele', 'Software Designer ', 'lib/images/apple.png', 85],
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[300],
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 75),

//             // App Bar
//             Padding(
//               padding: const EdgeInsets.only(left: 25.0),
//               child: Container(
//                 height: 50,
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.white),
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.grey[200],
//                 ),
//                 child: Image.asset(
//                   'lib/images/menu1.png',
//                   color: Colors.grey[800],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             // Discover Text
//             const Padding(
//               padding: EdgeInsets.only(left: 25.0),
//               child: Text(
//                 "Discover",
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
//               ),
//             ),

//             const SizedBox(height: 25),

//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 25.0),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 10),
//                       decoration: BoxDecoration(
//                         color: Colors.grey[200],
//                         border: Border.all(color: Colors.white),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Row(
//                         children: [
//                           SizedBox(
//                             height: 30,
//                             child: Image.asset('lib/images/search.png'),
//                           ),
//                           const SizedBox(width: 10),
//                           const Expanded(
//                             child: TextField(
//                               decoration: InputDecoration(
//                                 border: InputBorder.none,
//                                 hintText: 'Search for a job',
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Container(
//                     height: 50,
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: Colors.grey[800],
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Image.asset(
//                       'lib/images/pref.png',
//                       color: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 50),
//             Padding(
//               padding: const EdgeInsets.only(left: 25.0),
//               child: Text(
//                 'For You ',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
//               ),
//             ),
//             const SizedBox(height: 25),
//             Container(
//               height: 160,

//               //  color: Colors.blue[200],
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: jobsForYou.length,
//                 itemBuilder: (context, index) {
//                   return JobCard(
//                     companyName: jobsForYou[index][0],
//                     hourlyRate: jobsForYou[index][3],
//                     jobTile: jobsForYou[index][1],
//                     logoImagePath: jobsForYou[index][2],
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(height: 55),
//             Padding(
//               padding: const EdgeInsets.only(left: 25.0),
//               child: Text(
//                 'Recennteely Added  ',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
//               ),
//             ),
//             const SizedBox(height: 25),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 25.0),
//               child: ListView.builder(
//                 shrinkWrap: true, // Added shrinkWrap to prevent overflow
//                 physics:
//                     NeverScrollableScrollPhysics(), // Disable scrolling for the inner list
//                 itemCount: recentJobs.length,
//                 itemBuilder: (context, index) {
//                   return RecentlyJobCards(
//                     companyName: recentJobs[index][0],
//                     hourlyRate: recentJobs[index][3],
//                     jobTile: recentJobs[index][1],
//                     logoImagePath: recentJobs[index][2],
//                   );
//                 },
//               ),
//             ),
//             // Additional Content (if needed)
//           ],
//         ),
//       ),
//     );
//   }
// }
