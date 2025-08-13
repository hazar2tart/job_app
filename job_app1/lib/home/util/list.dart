// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:vote_app/home/model/candidate.dart';
// import 'package:vote_app/home/provider/voteprovider.dart';
// import 'package:vote_app/home/util/candate_grid.dart';

// class ListDetailsPage extends StatefulWidget {
//   final VoteList voteList;

//   const ListDetailsPage({Key? key, required this.voteList}) : super(key: key);

//   @override
//   State<ListDetailsPage> createState() => _ListDetailsPageState();
// }

// class _ListDetailsPageState extends State<ListDetailsPage> {
//   late bool hasVotedAll;

//   @override
//   void initState() {
//     super.initState();
//     hasVotedAll = widget.voteList.isVoted;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<VoteProvider>(context);

//     return Scaffold(
//       appBar: AppBar(title: Text('القائمة: ${widget.voteList.name}')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // Header: logo + name
//             Row(
//               children: [
//                 Image.asset(widget.voteList.logoPath, height: 60, width: 60),
//                 const SizedBox(width: 20),
//                 Text(
//                   widget.voteList.name,
//                   style: const TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),

//             // Goals
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children:
//                   widget.voteList.goals.map((goal) {
//                     return Row(
//                       children: [
//                         const Icon(Icons.grass_outlined, size: 6),
//                         const SizedBox(width: 8),
//                         Text(goal),
//                       ],
//                     );
//                   }).toList(),
//             ),

//             const SizedBox(height: 20),

//             // Vote buttons
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 ElevatedButton(
//                   onPressed:
//                       hasVotedAll
//                           ? null
//                           : () {
//                             provider.selectList(widget.voteList);
//                             provider.addVote();
//                             provider.addVoteList(widget.voteList);
//                             setState(() {
//                               hasVotedAll = true;
//                             });
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text("تم التصويت للقائمة"),
//                               ),
//                             );
//                           },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: hasVotedAll ? Colors.grey : null,
//                   ),
//                   child:
//                       hasVotedAll
//                           ? const Icon(Icons.check, color: Colors.white)
//                           : const Text("تصويت للكل"),
//                 ),
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (_) => CandidateGrid()),
//                     );
//                   },
//                   child: const Text("اختر مرشح"),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),

//             // Candidates Grid
//             Expanded(
//               child: GridView.builder(
//                 itemCount: widget.voteList.candidates.length,
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   mainAxisSpacing: 16,
//                   crossAxisSpacing: 16,
//                   childAspectRatio: 0.8,
//                 ),
//                 itemBuilder: (context, index) {
//                   final candidate = widget.voteList.candidates[index];

//                   return Card(
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         CircleAvatar(
//                           backgroundImage: AssetImage(candidate.imagePath),
//                           radius: 30,
//                         ),
//                         const SizedBox(height: 10),
//                         Text(
//                           candidate.name,
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         Text(
//                           candidate.jobTitle,
//                           style: const TextStyle(color: Colors.grey),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:vote_app/home/model/candidate.dart';
import 'package:vote_app/home/provider/voteprovider.dart';
import 'package:vote_app/home/util/JobCard.dart';
import 'package:vote_app/home/util/candate_grid.dart';
import 'package:vote_app/home/util/colors.dart';
import 'package:vote_app/home/util/list.dart';
import 'package:vote_app/home/util/personcv.dart';
import 'package:provider/provider.dart';

class ListDetailsPage extends StatefulWidget {
  final VoteList voteList;

  const ListDetailsPage({Key? key, required this.voteList}) : super(key: key);

  @override
  State<ListDetailsPage> createState() => _ListDetailsPageState();
}

class _ListDetailsPageState extends State<ListDetailsPage> {
  late bool hasVotedAll;

  @override
  void initState() {
    super.initState();
    hasVotedAll = widget.voteList.isVoted;
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VoteProvider>(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primaryColor,
        title: Text(
          'القائمة: ${widget.voteList.name}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.grey[50]!, Colors.grey[100]!],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Enhanced Header with logo + name
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 1,
                                blurRadius: 3,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 35,
                            backgroundColor: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(widget.voteList.logoPath),
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.voteList.name,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                height: 3,
                                width: 60,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                            hasVotedAll
                                ? null
                                : () {
                                  provider.selectList(widget.voteList);
                                  provider.addVote();
                                  provider.addVoteList(widget.voteList);
                                  setState(() {
                                    hasVotedAll = true;
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text(
                                        "تم التصويت للقائمة",
                                        style: TextStyle(fontSize: 16),
                                      ),
                                      backgroundColor: AppColors.primaryColor,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  );
                                },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              hasVotedAll
                                  ? Colors.grey
                                  : AppColors.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 3,
                        ),
                        icon: Icon(
                          hasVotedAll ? Icons.check_circle : Icons.how_to_vote,
                        ),
                        label: Text(
                          hasVotedAll ? "تم التصويت" : "تصويت للكل",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                            hasVotedAll
                                ? null
                                : () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => CandidateGrid(),
                                    ),
                                  );
                                },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(color: AppColors.primaryColor),
                          ),
                          elevation: 2,
                        ),
                        icon: const Icon(Icons.person_search),
                        label: const Text(
                          "اختر مرشح",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Goals Card
                SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Card(
                    //elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.flag_rounded, color: Colors.green),
                              SizedBox(width: 8),
                              Text(
                                "الأهداف",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Divider(),
                          const SizedBox(height: 5),
                          ...widget.voteList.goals.map((goal) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4.0,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.check_circle_outline,
                                    color: Colors.green,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      goal,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),
                ),

                // Vote buttons
                const SizedBox(height: 16),

                // Candidates Header
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.people, color: AppColors.primaryColor),
                      const SizedBox(width: 8),
                      const Text(
                        "المرشحون",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "${widget.voteList.candidates.length} مرشح",
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                // Candidates Grid
                SizedBox(
                  height: 600,
                  child: GridView.builder(
                    itemCount: widget.voteList.candidates.length,
                    padding: const EdgeInsets.only(top: 8),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.75,
                        ),
                    itemBuilder: (context, index) {
                      final candidate = widget.voteList.candidates[index];

                      return Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: InkWell(
                          onTap: () {
                            // Could navigate to candidate details
                          },
                          borderRadius: BorderRadius.circular(15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 10),
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.primaryColor,
                                          spreadRadius: 1,
                                          blurRadius: 5,
                                        ),
                                      ],
                                    ),
                                    child: CircleAvatar(
                                      backgroundImage: AssetImage(
                                        candidate.imagePath,
                                      ),
                                      radius: 45,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: Text(
                                  candidate.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: Text(
                                  candidate.jobTitle,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 14,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
