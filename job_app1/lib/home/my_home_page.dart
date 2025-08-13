import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:vote_app/home/provider/voteprovider.dart';
import 'package:vote_app/home/util/JobCard.dart';
import 'package:vote_app/home/util/colors.dart';
import 'package:vote_app/home/util/list.dart';
import 'package:vote_app/home/util/personcv.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // final List<VoteList> listVoteForYou = [
  //   VoteList(
  //     name: 'نسيج',
  //     logoPath: 'assets/images/uber.png',
  //     goals: ['تحسين البنية التحتية', 'تمكين الشباب'],
  //     candidates: [
  //       Candidate(
  //         name: 'سيمار',
  //         jobTitle: 'نساج',
  //         imagePath: 'assets/images/nike.png',
  //         cv: 'CV Placeholder',
  //         plan: 'Plan Placeholder',
  //         voteCount: 25,
  //         voteListName: "نسيج",
  //       ),
  //       Candidate(
  //         name: 'أحمد',
  //         jobTitle: 'مهندس',
  //         imagePath: 'assets/images/apple.png',
  //         cv: 'CV Placeholder',
  //         plan: 'Plan Placeholder',
  //         voteCount: 18,
  //         voteListName: "نسيج",
  //       ),
  //     ],
  //   ),
  //   VoteList(
  //     name: 'نسيج',
  //     logoPath: 'assets/images/uber.png',
  //     goals: ['تحسين البنية التحتية', 'تمكين الشباب'],
  //     candidates: [
  //       Candidate(
  //         name: 'سيمار',
  //         jobTitle: 'نساج',
  //         imagePath: 'assets/images/nike.png',
  //         cv: 'CV Placeholder',
  //         plan: 'Plan Placeholder',
  //         voteCount: 25,
  //         voteListName: "نسيج",
  //       ),
  //       Candidate(
  //         name: 'أحمد',
  //         jobTitle: 'مهندس',
  //         imagePath: 'assets/images/apple.png',
  //         cv: 'CV Placeholder',
  //         plan: 'Plan Placeholder',
  //         voteCount: 18,
  //         voteListName: "نسيج",
  //       ),
  //     ],
  //   ),
  //   VoteList(
  //     name: 'نسيج',
  //     logoPath: 'assets/images/uber.png',
  //     goals: ['تحسين البنية التحتية', 'تمكين الشباب'],
  //     candidates: [
  //       Candidate(
  //         name: 'سيمار',
  //         jobTitle: 'نساج',
  //         imagePath: 'assets/images/nike.png',
  //         cv: 'CV Placeholder',
  //         plan: 'Plan Placeholder',
  //         voteCount: 25,
  //         voteListName: "نسيج",
  //       ),
  //       Candidate(
  //         name: 'أحمد',
  //         jobTitle: 'مهندس',
  //         imagePath: 'assets/images/apple.png',
  //         cv: 'CV Placeholder',
  //         plan: 'Plan Placeholder',
  //         voteCount: 18,
  //         voteListName: "نسيج",
  //       ),
  //     ],
  //   ),
  //   VoteList(
  //     name: 'نسيج',
  //     logoPath: 'assets/images/uber.png',
  //     goals: ['تحسين البنية التحتية', 'تمكين الشباب'],
  //     candidates: [
  //       // Candidate(
  //       //   name: 'سيمار',
  //       //   jobTitle: 'نساج',
  //       //   imagePath: 'assets/images/nike.png',
  //       //   cv: 'CV Placeholder',
  //       //   plan: 'Plan Placeholder',
  //       //   voteCount: 25,
  //       // ),
  //       // Candidate(
  //       //   name: 'أحمد',
  //       //   jobTitle: 'مهندس',
  //       //   imagePath: 'assets/images/apple.png',
  //       //   cv: 'CV Placeholder',
  //       //   plan: 'Plan Placeholder',
  //       //   voteCount: 18,
  //       // ),
  //     ],
  //   ),
  //   // Repeat for other lists...
  // ];

  // final List<Candidate> persons = [
  //   Candidate(
  //     name: 'سيمار',
  //     jobTitle: 'نساج',
  //     imagePath: 'assets/images/nike.png',
  //     cv: 'CV Placeholder',
  //     plan: 'Plan Placeholder',
  //     voteCount: 25,
  //     voteListName: "نسيج",
  //   ),
  //   Candidate(
  //     name: 'لعهج',
  //     jobTitle: 'ادج',
  //     imagePath: 'assets/images/google.png',
  //     cv: 'CV Placeholder',
  //     plan: 'Plan Placeholder',
  //     voteCount: 30,
  //     voteListName: "نسيج",
  //   ),
  //   Candidate(
  //     name: 'اغصىهييج',
  //     jobTitle: 'غثلعيج',
  //     imagePath: 'assets/images/apple.png',
  //     cv: 'CV Placeholder',
  //     plan: 'Plan Placeholder',
  //     voteCount: 22,
  //     voteListName: "نسيج",
  //   ),
  // ];

  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final filteredLists = context.watch<VoteProvider>().filteredLists;

    final filteredPersons = context.watch<VoteProvider>().filteredPersons;
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // App Bar
            // Padding(
            //   padding: const EdgeInsets.only(left: 0.0),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceAround,
            //         //   crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           const SizedBox(height: 8),
            //           Consumer<VoteProvider>(
            //             builder: (context, userProvider, _) {
            //               return Text(
            //                 "مرحبًا، ${userProvider.userName}",
            //                 style: const TextStyle(
            //                   fontSize: 16,
            //                   color: Colors.black,
            //                 ),
            //               );
            //             },
            //           ),
            //           Container(
            //             height: 50,
            //             padding: const EdgeInsets.all(8),
            //             decoration: BoxDecoration(
            //               border: Border.all(color: Colors.white),
            //               borderRadius: BorderRadius.circular(12),
            //               color: Colors.grey[200],
            //             ),
            //             child: Image.asset(
            //               'assets/images/menu1.png',
            //               color: Colors.grey[800],
            //             ),
            //           ),
            //         ],
            //       ),
            //     ],
            //   ),
            //),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Consumer<VoteProvider>(
                        builder: (context, userProvider, _) {
                          //  child:
                          return Text(
                            "مرحبًا، ${userProvider.userName}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 21,
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  //prof pic
                  Container(
                    padding: EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      //   color: Colors.deepPurple[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(
                        'assets/images/hazar.jpg',
                        height: 40,
                        width: 40,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // //card
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 18.0),
            //   child: Container(
            //     padding: EdgeInsets.all(14),
            //     decoration: BoxDecoration(
            //       color: Colors.white,
            //       borderRadius: BorderRadius.circular(12),
            //     ),
            //     child: Row(
            //       children: [
            //         //anim
            //         Container(
            //           height: 100,
            //           width: 100,
            //           child: Image.asset('assets/images/vote_1.jpg'),
            //           //  color: Colors.deepPurple[200],
            //           //              child: Lottie.network(
            //           // 'https://lottie.host/cb3a286c-2dfa-44a3-9d49-ebb3520c8644/slAWtuZYxb.lottie',
            //           // errorBuilder: (context, error, stackTrace) {
            //           //   debugPrint("❌ Lottie Load Error: $error");
            //           //   return Column(
            //           //     mainAxisAlignment: MainAxisAlignment.center,
            //           //     children: [
            //           //       Icon(Icons.error, color: Colors.red),
            //           //       Text("خطأ في التحميل!", style: TextStyle(color: Colors.red)),
            //           //     ],
            //           //   );})
            //         ),

            //         // child: Lottie.asset(
            //         //   'assets/doctor_animation.json', // Local file
            //         //   // errorBuilder: (context, error, stackTrace) {
            //         //   //   print('hello : /$error');
            //         //   //   return Icon(Icons.error, color: Colors.red);
            //         //   // },
            //         //    ),
            //         // ),
            //         SizedBox(width: 25),
            //         //how do
            //         Expanded(
            //           child: Column(
            //             crossAxisAlignment: CrossAxisAlignment.start,
            //             children: [
            //               Text(
            //                 "كيف تختار الاصح",
            //                 style: TextStyle(
            //                   fontWeight: FontWeight.bold,
            //                   fontSize: 16,
            //                 ),
            //               ),
            //               SizedBox(height: 12),
            //               Text(
            //                 "نصاىح على اهم الفىات",
            //                 style: TextStyle(fontSize: 14),
            //               ),
            //               SizedBox(height: 12),
            //               Container(
            //                 padding: EdgeInsets.all(12),
            //                 decoration: BoxDecoration(
            //                   color: const Color.fromARGB(255, 117, 143, 205),
            //                   borderRadius: BorderRadius.circular(12),
            //                 ),
            //                 child: Center(
            //                   child: Text(
            //                     'هيا بنا',
            //                     style: TextStyle(color: Colors.white),
            //                   ),
            //                 ),
            //               ),
            //             ],
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            CarouselSlider.builder(
              itemCount: 3,
              options: CarouselOptions(
                height: 140.0,

                // نفس ارتفاع الكروت
                autoPlay: true,
                enlargeCenterPage: false,
                aspectRatio: 1,
                enableInfiniteScroll: true,
                autoPlayInterval: const Duration(seconds: 3),
                viewportFraction: 0.7, // ⬅️ لعرض بطاقتين ونصف تقريبًا
              ),
              itemBuilder: (context, index, realIdx) {
                final cards = [
                  VotingTipCard(
                    imagePath: 'assets/images/vote_1.jpg',
                    title: 'كيف تختار ',
                    subtitle: 'نصاىح مهمه',
                    onPressed: () {
                      print('Card 1 pressed');
                    },
                  ),
                  VotingTipCard(
                    imagePath: 'assets/images/vote_2.jpg',
                    title: 'اعرف حقوقك',
                    subtitle: 'معلومات مهم',
                    onPressed: () {
                      print('Card 2 pressed');
                    },
                  ),
                  VotingTipCard(
                    imagePath: 'assets/images/vote_3.jpg',
                    title: 'كن واعي',
                    subtitle: 'اختيارك مهم',
                    onPressed: () {
                      print('Card 3 pressed');
                    },
                  ),
                ];

                return cards[index];
              },
            ),

            // SingleChildScrollView(
            //   scrollDirection: Axis.horizontal,
            //   child: Row(
            //     children: [
            //       VotingTipCard(
            //         imagePath: 'assets/images/vote_1.jpg',
            //         title: 'كيف تختار الاصح',
            //         subtitle: 'نصاىح على اهم الفىات',
            //         onPressed: () {
            //           print('Card 1 pressed');
            //         },
            //       ),
            //       VotingTipCard(
            //         imagePath: 'assets/images/vote_2.jpg',
            //         title: 'اعرف حقوقك',
            //         subtitle: 'معلومات مهم',
            //         onPressed: () {
            //           print('Card 2 pressed');
            //         },
            //       ),
            //       VotingTipCard(
            //         imagePath: 'assets/images/vote_3.jpg',
            //         title: 'كن واعي',
            //         subtitle: 'اختيارك يحدد المستقبل',
            //         onPressed: () {
            //           print('Card 3 pressed');
            //         },
            //       ),
            //     ],
            //   ),
            // ),
            const SizedBox(height: 25),

            // Discover Text
            // const Padding(
            //   padding: EdgeInsets.only(left: 25.0),
            //   child: Text(
            //     "اكتشف",
            //     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            //   ),
            // ),

            //   const SizedBox(height: 5),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.5),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: ' ابحث هنا',
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(13.0),
                          child: Image.asset(
                            'assets/images/search.png',
                            height: 5,
                            width: 5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 5),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),
                  Container(
                    height: 50,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset(
                      'assets/images/pref.png',
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                  child: Text(
                    'لواىح الانخابيه',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28.0),
                  child: Text(
                    'رويه الجميع',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[500],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 17),
            SizedBox(
              height: 153,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filteredLists.length,
                itemBuilder: (context, index) {
                  final voteList = filteredLists[index];

                  return Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ListDetailsPage(voteList: voteList),
                          ),
                        );
                      },
                      child: VoteListCard(
                        backgroundColor: AppColors.primaryColor,
                        companyName: voteList.name,
                        hourlyRate: 0, // إذا مش ضروري احذفيه
                        jobTitle: '', // إذا مش ضروري احذفيه
                        logoImagePath: voteList.logoPath,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (_) => ListDetailsPage(voteList: voteList),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                  child: Text(
                    'المرشحين',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28.0),
                  child: Text(
                    'رويه الجميع',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[500],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredPersons.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  final job = filteredPersons[index];
                  if (job != null) {
                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Logo
                            ClipRRect(
                              borderRadius: BorderRadius.circular(50),
                              child: Container(
                                height: 100,
                                width: 100,
                                color: const Color.fromARGB(26, 96, 125, 139),
                                child: Image.asset(
                                  job.imagePath,
                                  height: 100,
                                  //    width: 60,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 3),
                            // Company Name
                            Text(
                              job.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            // const SizedBox(height: 2),
                            // // Job Title
                            // Text(
                            //   job.jobTitle,
                            //   style: const TextStyle(color: Colors.grey),
                            // ),
                            const SizedBox(height: 12),
                            // Follow Button
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) => PersonCVPage(
                                          candidate: job,
                                          // name: job.name,
                                          // title: job.jobTitle,
                                          // imagePath: job.imagePath,
                                          // cv: "CV Placeholder",
                                          // plan: "Plan Placeholder",
                                          // voteListName: job.voteListName,
                                          //     votes: job[0],
                                        ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 8,
                                ),
                              ),
                              child: const Text("متابعه"),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else {
                    return Container(); // Empty container to handle invalid state
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VotingTipCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final VoidCallback onPressed;

  const VotingTipCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      width: 300, // حجم الكارت
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // صورة
          Container(height: 100, width: 100, child: Image.asset(imagePath)),
          const SizedBox(width: 20),
          // محتوى النص
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 12),
                Text(subtitle, style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: onPressed,
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'هيا بنا',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
