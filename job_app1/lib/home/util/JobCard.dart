// import 'package:flutter/material.dart';

// class VoteListCard extends StatelessWidget {
//   final String companyName;
//   final String jobTile;
//   final String logoImagePath;
//   final int hourlyRate;
//   const VoteListCard({
//     super.key,
//     required this.companyName,
//     required this.hourlyRate,
//     required this.jobTile,
//     required this.logoImagePath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 25.0),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(12),
//         child: Container(
//           width: 200,
//           padding: EdgeInsets.all(12),
//           color: Colors.grey[200],
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(height: 60, child: Image.asset(logoImagePath)),

//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: Container(
//                       color: Colors.grey[500],
//                       padding: EdgeInsets.all(8),

//                       child: Text(
//                         'Part Time',
//                         style: TextStyle(color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8.0),
//                 child: Text(
//                   jobTile,
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
//                 ),
//               ),
//               Text('\$ ' + hashCode.toString()),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';

import 'package:flutter/material.dart';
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

class VoteListCard extends StatefulWidget {
  final String companyName;
  final String jobTitle;
  final String logoImagePath;
  final int hourlyRate;
  final Color backgroundColor;
  final bool isSelected;
  final VoidCallback onTap;

  const VoteListCard({
    Key? key,
    required this.companyName,
    required this.hourlyRate,
    required this.jobTitle,
    required this.logoImagePath,
    this.backgroundColor = const Color(0xFFF2F3F7),
    this.isSelected = false,
    required this.onTap,
  }) : super(key: key);

  @override
  State<VoteListCard> createState() => _VoteListCardState();
}

class _VoteListCardState extends State<VoteListCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _opacityAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _controller.forward(),
      onExit: (_) => _controller.reverse(),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Opacity(
                opacity: _opacityAnimation.value,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Container(
                    height: 270,
                    width: 240,
                    decoration: BoxDecoration(
                      color: widget.backgroundColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                      border:
                          widget.isSelected
                              ? Border.all(color: Colors.blue, width: 2.5)
                              : null,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          // Background design elements
                          Positioned(
                            top: -15,
                            right: -15,
                            child: Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                color: widget.backgroundColor.withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: -20,
                            left: -20,
                            child: Container(
                              height: 80,
                              width: 80,
                              decoration: BoxDecoration(
                                color: widget.backgroundColor.withOpacity(0.4),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),

                          // Card content
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Top row with logo and badge
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 53,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(15),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.05,
                                            ),
                                            blurRadius: 5,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      padding: const EdgeInsets.all(4),
                                      child: Image.asset(
                                        widget.logoImagePath,
                                        fit: BoxFit.contain,
                                      ),
                                    ),

                                    Container(
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                          155,
                                          3,
                                          168,
                                          244,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          // BoxShadow(
                                          //   color: Colors.blue.withOpacity(0.2),
                                          //   blurRadius: 5,
                                          //   offset: const Offset(0, 3),
                                          // ),
                                        ],
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 25,
                                        vertical: 10,
                                      ),
                                      child: const Text(
                                        'انتخب',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 15),

                                // Company name in large font
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      widget.companyName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: Colors.white,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.05,
                                            ),
                                            blurRadius: 5,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      padding: const EdgeInsets.all(8),
                                      child: const Icon(
                                        Icons.arrow_forward,
                                        size: 16,
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 4),

                                // Job Title if available
                                if (widget.jobTitle.isNotEmpty)
                                  Text(
                                    widget.jobTitle,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey[700],
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),

                                const SizedBox(height: 15),

                                // Bottom row with rate and apply button
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Row(
                                    //   children: [
                                    //     Icon(
                                    //       Icons.attach_money,
                                    //       size: 20,
                                    //       color: Colors.green[700],
                                    //     ),
                                    //     Text(
                                    //       widget.hourlyRate > 0
                                    //           ? '${widget.hourlyRate}/hr'
                                    //           : 'Competitive',
                                    //       style: TextStyle(
                                    //         fontWeight: FontWeight.bold,
                                    //         color: Colors.green[700],
                                    //         fontSize: 14,
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Auto-scrolling horizontal list of VoteListCards
class AnimatedVoteListScroller extends StatefulWidget {
  final List<Map<String, dynamic>> voteListData;
  final Function(int) onCardSelected;

  const AnimatedVoteListScroller({
    Key? key,
    required this.voteListData,
    required this.onCardSelected,
  }) : super(key: key);

  @override
  State<AnimatedVoteListScroller> createState() =>
      _AnimatedVoteListScrollerState();
}

class _AnimatedVoteListScrollerState extends State<AnimatedVoteListScroller>
    with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  late AnimationController _autoScrollController;
  int _selectedIndex = 0;
  bool _userScrolling = false;
  Timer? _scrollTimer;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _autoScrollController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();

    _autoScrollController.addListener(_autoScroll);
    _scrollController.addListener(_userScrollListener);

    // Reset the user scrolling flag after a delay
    _scrollTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_userScrolling) {
        setState(() {
          _userScrolling = false;
        });
      }
    });
  }

  void _userScrollListener() {
    if (_scrollController.position.isScrollingNotifier.value) {
      setState(() {
        _userScrolling = true;
      });
    }
  }

  void _autoScroll() {
    if (!_userScrolling &&
        _scrollController.hasClients &&
        widget.voteListData.length > 2) {
      final double maxScroll = _scrollController.position.maxScrollExtent;
      final double currentScroll = _scrollController.offset;
      final double scrollAmount = maxScroll * _autoScrollController.value;

      _scrollController.jumpTo(scrollAmount);
    }
  }

  @override
  void dispose() {
    _autoScrollController.removeListener(_autoScroll);
    _autoScrollController.dispose();
    _scrollController.removeListener(_userScrollListener);
    _scrollController.dispose();
    _scrollTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Generate colors based on index
    List<Color> cardColors =
        widget.voteListData.map((data) {
          // Use predefined colors or generate based on index
          List<Color> palette = [
            const Color(0xFFF2F3F7), // Light gray
            const Color(0xFFE8F4F8), // Light blue
            const Color(0xFFF8F4E8), // Light yellow
            const Color(0xFFF4E8F8), // Light purple
            const Color(0xFFE8F8E8), // Light green
            const Color(0xFFF8E8E8), // Light red
          ];

          int colorIndex = widget.voteListData.indexOf(data) % palette.length;
          return palette[colorIndex];
        }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 25.0, bottom: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'For You',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
              ),
              Row(
                children: [
                  for (int i = 0; i < widget.voteListData.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3.0),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: _selectedIndex == i ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color:
                              _selectedIndex == i
                                  ? Colors.blue
                                  : Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  const SizedBox(width: 25),
                ],
              ),
            ],
          ),
        ),
        SizedBox(
          height: 200,
          child: NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification notification) {
              if (notification is ScrollEndNotification) {
                // Calculate which item is most visible
                final itemWidth = 256.0; // Card width + padding
                int index = (_scrollController.offset / itemWidth).round();
                index = index.clamp(0, widget.voteListData.length - 1);

                if (_selectedIndex != index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                  widget.onCardSelected(index);
                }
              }
              return true;
            },
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 25),
              itemCount: widget.voteListData.length,
              itemBuilder: (context, index) {
                final data = widget.voteListData[index];
                return VoteListCard(
                  companyName: data['name'],
                  hourlyRate: data['hourlyRate'] ?? 0,
                  jobTitle: data['jobTitle'] ?? '',
                  logoImagePath: data['logoPath'],
                  backgroundColor: cardColors[index],
                  isSelected: _selectedIndex == index,
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                    widget.onCardSelected(index);
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

// Example of how to use the AnimatedVoteListScroller in your HomePage:
/*
// In your HomePage class:

// Sample data (replace with your actual data)
final List<Map<String, dynamic>> voteListData = [
  {
    'name': 'نسيج',
    'logoPath': 'lib/images/uber.png',
    'jobTitle': 'Software Development',
    'hourlyRate': 25,
  },
  {
    'name': 'تطوير',
    'logoPath': 'lib/images/google.png',
    'jobTitle': 'Web Design',
    'hourlyRate': 30,
  },
  // Add more items...
];

// Inside build method:
AnimatedVoteListScroller(
  voteListData: voteListData,
  onCardSelected: (index) {
    // Handle selection, e.g., navigate to details page
    final selectedList = voteListData[index];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ListDetailsPage(voteList: convertToVoteList(selectedList)),
      ),
    );
  },
),
*/
