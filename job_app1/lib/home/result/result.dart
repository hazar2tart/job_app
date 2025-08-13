import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:vote_app/home/provider/voteprovider.dart';
import 'package:vote_app/home/util/colors.dart';

class ResultsPage extends StatefulWidget {
  const ResultsPage({Key? key}) : super(key: key);

  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // Simulate loading data
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VoteProvider>(context);
    final allVotes = provider.getAllCandidateVotes();
    final totalVotes = provider.getAllTotalVotes();

    // This would typically come from your provider
    final topCandidates = _getTopCandidates(provider);

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text(
            'نتائج التصويت',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (allVotes.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text(
            'نتائج التصويت',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.how_to_vote_outlined,
                size: 80,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 20),
              Text(
                'لا توجد نتائج لتعرضها.',
                style: TextStyle(fontSize: 18, color: Colors.grey[700]),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                icon: const Icon(Icons.refresh),
                label: const Text('تحديث البيانات'),
                onPressed: () {
                  setState(() {
                    _isLoading = true;
                  });
                  Future.delayed(const Duration(milliseconds: 800), () {
                    if (mounted) {
                      setState(() {
                        _isLoading = false;
                      });
                    }
                  });
                },
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'نتائج التصويت',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primaryColor,
          labelColor: AppColors.primaryColor,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'ملخص'),
            Tab(text: 'القوائم'),
            Tab(text: 'المرشحين'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Summary Tab
          _buildSummaryTab(context, allVotes, totalVotes, topCandidates),

          // Lists Tab
          _buildListsTab(context, allVotes),

          // Candidates Tab
          _buildCandidatesTab(context, allVotes),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.share),
        onPressed: () {
          _showShareDialog(context);
        },
      ),
    );
  }

  Widget _buildSummaryTab(
    BuildContext context,
    Map<String, List<Map<String, dynamic>>> allVotes,
    int totalVotes,
    List<Map<String, dynamic>> topCandidates,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Total Votes Card
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'إجمالي الأصوات',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).primaryColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          totalVotes.toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  LinearPercentIndicator(
                    lineHeight: 8.0,
                    percent: 1.0,
                    progressColor: AppColors.primaryColor,
                    backgroundColor: Colors.grey[300],
                    barRadius: const Radius.circular(4),
                    animation: true,
                    animationDuration: 1000,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Top Candidates Section
          const Text(
            'أفضل المرشحين',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // Top Candidates Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: topCandidates.length > 4 ? 4 : topCandidates.length,
            itemBuilder: (context, index) {
              final candidate = topCandidates[index];
              final percentage = (candidate['votes'] / totalVotes) * 100;

              return Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage(
                          candidate['imagePath'] ??
                              'assets/images/placeholder.png',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        candidate['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        candidate['listName'],
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      CircularPercentIndicator(
                        radius: 30.0,
                        lineWidth: 5.0,
                        percent: percentage / 100,
                        center: Text(
                          '${percentage.toStringAsFixed(1)}%',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        progressColor: _getColorForRank(index),
                        backgroundColor: Colors.grey[300]!,
                        animation: true,
                        animationDuration: 1500,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          // Vote Distribution Chart
          const Text(
            'توزيع الأصوات حسب القوائم',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                height: 200,
                child: PieChart(
                  PieChartData(
                    sections: _generatePieChartSections(allVotes, totalVotes),
                    centerSpaceRadius: 40,
                    sectionsSpace: 2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListsTab(
    BuildContext context,
    Map<String, List<Map<String, dynamic>>> allVotes,
  ) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: allVotes.entries.length,
      itemBuilder: (context, index) {
        final entry = allVotes.entries.elementAt(index);
        final listName = entry.key;
        final candidates = entry.value;
        final logoPath =
            candidates.isNotEmpty ? candidates.first['logoPath'] : null;

        // Calculate list total votes
        int listTotalVotes = 0;
        candidates.forEach((candidate) {
          listTotalVotes += candidate['votes'] as int;
        });

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ExpansionTile(
            title: Row(
              children: [
                // CircleAvatar(
                //   radius: 20,
                //   backgroundImage:

                //   // AssetImage(_getListLogoPath(listName)),
                // ),
                CircleAvatar(
                  radius: 20,
                  backgroundImage:
                      logoPath != null
                          ? AssetImage(logoPath)
                          : const AssetImage('assets/images/placeholder.png'),
                ),

                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'إجمالي الأصوات: $listTotalVotes',
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: LinearPercentIndicator(
                  lineHeight: 8.0,
                  percent: candidates.isEmpty ? 0 : 1.0,
                  progressColor: AppColors.primaryColor,
                  backgroundColor: Colors.grey[300],
                  barRadius: const Radius.circular(4),
                  animation: true,
                ),
              ),
              const Divider(height: 1),
              ...candidates.map((candidateData) {
                final candidateName = candidateData['name'];
                final votes = candidateData['votes'];

                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(
                      candidateData['imagePath'] ??
                          'assets/images/placeholder.png',
                    ),
                  ),
                  title: Text(candidateName),
                  subtitle: Text(candidateData['jobTitle'] ?? ''),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'أصوات: $votes',
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  onTap: () {
                    _showCandidateDetails(context, candidateData);
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCandidatesTab(
    BuildContext context,
    Map<String, List<Map<String, dynamic>>> allVotes,
  ) {
    // Flatten all candidates into a single list
    final allCandidates = <Map<String, dynamic>>[];

    allVotes.forEach((listName, candidates) {
      candidates.forEach((candidate) {
        allCandidates.add({...candidate, 'listName': listName});
      });
    });

    // Sort by votes (descending)
    allCandidates.sort(
      (a, b) => (b['votes'] as int).compareTo(a['votes'] as int),
    );

    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'بحث عن مرشح...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.grey[200],
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
          ),
        ),

        // List of candidates
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: allCandidates.length,
            itemBuilder: (context, index) {
              final candidate = allCandidates[index];
              final rank = index + 1;

              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: Stack(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundImage: AssetImage(
                          candidate['imagePath'] ??
                              'assets/images/placeholder.png',
                        ),
                      ),
                      if (rank <= 3)
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: _getColorForRank(rank - 1),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Center(
                              child: Text(
                                rank.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  title: Text(
                    candidate['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${candidate['listName']} | ${candidate['jobTitle'] ?? ''}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'أصوات: ${candidate['votes']}',
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'المركز: $rank',
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                  onTap: () {
                    _showCandidateDetails(context, candidate);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Helper method to show candidate details
  void _showCandidateDetails(
    BuildContext context,
    Map<String, dynamic> candidateData,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          maxChildSize: 0.9,
          minChildSize: 0.5,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: 5,
                      width: 40,
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2.5),
                      ),
                    ),
                    CircleAvatar(
                      backgroundImage: AssetImage(
                        candidateData['imagePath'] ??
                            'assets/images/placeholder.png',
                      ),
                      radius: 50,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      candidateData['name'],
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      candidateData['jobTitle'] ?? '',
                      style: TextStyle(color: Colors.grey[600], fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'ينتمي إلى لائحة: ${candidateData['listName'] ?? ''}',
                        style: const TextStyle(color: AppColors.primaryColor),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '${candidateData['votes'] ?? 0}',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              const Text(
                                'أصوات',
                                style: TextStyle(color: Colors.green),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                '5',
                                style: TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              const Text(
                                'المركز',
                                style: TextStyle(color: Colors.orange),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "السيرة الذاتية:",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      candidateData['cv'] ?? 'لا توجد معلومات متاحة.',
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 20),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "ما سيفعله للبلد:",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      candidateData['plan'] ?? 'لا توجد معلومات متاحة.',
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.how_to_vote),
                      label: const Text("صوّت للمرشح"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        // Handle vote here
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("تم التصويت للمرشح")),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Helper method to show share dialog
  void _showShareDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('مشاركة النتائج'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('قم بمشاركة نتائج التصويت مع الآخرين'),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildShareOption(
                    context,
                    Icons.call,
                    'واتساب',
                    Colors.green,
                  ),
                  _buildShareOption(
                    context,
                    Icons.facebook,
                    'فيسبوك',
                    Colors.blue,
                  ),
                  _buildShareOption(
                    context,
                    Icons.telegram,
                    'تلغرام',
                    Colors.blue[300]!,
                  ),
                  _buildShareOption(
                    context,
                    Icons.link,
                    'نسخ الرابط',
                    Colors.grey,
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
          ],
        );
      },
    );
  }

  // Helper method to build share option
  Widget _buildShareOption(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
  ) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('تم مشاركة النتائج عبر $label')));
      },
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  // Helper method to get top candidates
  // List<Map<String, dynamic>> _getTopCandidates(
  //   Map<String, List<Map<String, dynamic>>> allVotes,
  // ) {
  //   final allCandidates = <Map<String, dynamic>>[];

  //   allVotes.forEach((listName, candidates) {
  //     candidates.forEach((candidate) {
  //       allCandidates.add({...candidate, 'listName': listName});
  //     });
  //   });

  //   // Sort by votes (descending)
  //   allCandidates.sort(
  //     (a, b) => (b['votes'] as int).compareTo(a['votes'] as int),
  //   );

  //   return allCandidates;
  // }
  List<Map<String, dynamic>> _getTopCandidates(VoteProvider provider) {
    final allCandidates = <Map<String, dynamic>>[];

    for (var voteList in provider.voteLists) {
      for (var candidate in voteList.candidates) {
        allCandidates.add({
          'name': candidate.name,
          'votes': candidate.voteCount,
          'listName': voteList.name,
          'imagePath': candidate.imagePath,
        });
      }
    }

    // Sort by vote count
    allCandidates.sort(
      (a, b) => (b['votes'] as int).compareTo(a['votes'] as int),
    );

    return allCandidates;
  }

  // Helper method to generate pie chart sections
  List<PieChartSectionData> _generatePieChartSections(
    Map<String, List<Map<String, dynamic>>> allVotes,
    int totalVotes,
  ) {
    final sections = <PieChartSectionData>[];
    final colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
    ];

    int index = 0;
    allVotes.forEach((listName, candidates) {
      int listVotes = 0;
      candidates.forEach((candidate) {
        listVotes += candidate['votes'] as int;
      });

      final percentage = totalVotes > 0 ? (listVotes / totalVotes) * 100 : 0;

      sections.add(
        PieChartSectionData(
          color: colors[index % colors.length],
          value: listVotes.toDouble(),
          title: '${percentage.toStringAsFixed(1)}%',
          radius: 60,
          titleStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );

      index++;
    });

    return sections;
  }

  // Helper methods for UI
  Color _getColorForRank(int rank) {
    switch (rank) {
      case 0:
        return Colors.amber;
      case 1:
        return Colors.grey[400]!;
      case 2:
        return Colors.brown[300]!;
      default:
        return AppColors.primaryColor;
    }
  }

  // String _getListLogoPath(String listName) {
  //   // This should be replaced with actual logic to get list logo
  //   return 'assets/images/list_logo.png';
  // }
}
