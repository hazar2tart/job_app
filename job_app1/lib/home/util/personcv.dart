import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:vote_app/home/model/candidate.dart';
import 'package:vote_app/home/provider/voteprovider.dart';
import 'package:vote_app/home/util/JobCard.dart';
import 'package:vote_app/home/util/colors.dart';
import 'package:vote_app/home/util/list.dart';
import 'package:vote_app/home/util/personcv.dart';

class PersonCVPage extends StatelessWidget {
  final Candidate candidate;

  const PersonCVPage({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<VoteProvider>();
    final updatedCandidate = provider.getCandidateByName(candidate.name);
    final hasVoted = provider.hasVotedFor(candidate);

    return Scaffold(
      appBar: AppBar(
        title: Text(" ${updatedCandidate.name}"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Top row with vote count (left) and image (right)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Vote count and button (top left)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "عدد الأصوات: ${updatedCandidate.voteCount}",
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // يفترض أن عندك provider فيه قائمة التصويت أو قائمة بأسماء المرشحين المصوّت لهم
                      ElevatedButton.icon(
                        onPressed:
                            hasVoted
                                ? null // إذا صوّت لا يمكن الضغط عليه
                                : () {
                                  provider.voteForCandidate(updatedCandidate);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("تم التصويت للمرشح"),
                                    ),
                                  );
                                },
                        icon: Icon(
                          hasVoted ? Icons.check_circle : Icons.how_to_vote,
                          color:
                              hasVoted
                                  ? const Color.fromARGB(65, 76, 175, 79)
                                  : Colors.white,
                        ),
                        label: Text(
                          hasVoted ? "تم التصويت" : "صوّت له",
                          style: TextStyle(
                            color:
                                hasVoted
                                    ? const Color.fromARGB(62, 76, 175, 79)
                                    : Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              hasVoted
                                  ? Colors.grey.shade300
                                  : AppColors.primaryColor,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  // Candidate image (top right)
                  CircleAvatar(
                    backgroundImage: AssetImage(updatedCandidate.imagePath),
                    radius: 60,
                    backgroundColor: Colors.grey.shade200,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Candidate name and job title
              Text(
                updatedCandidate.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                updatedCandidate.jobTitle,
                style: const TextStyle(color: Colors.grey, fontSize: 16),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),
              Text(
                "ينتمي إلى لائحة: ${updatedCandidate.voteListName}",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 24),

              // CV section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "السيرة الذاتية:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildBulletPoints(updatedCandidate.cv),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Plan section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "ما سيفعله للبلد:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildBulletPoints(updatedCandidate.plan),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to convert text into bullet points
  Widget _buildBulletPoints(String text) {
    // Split by newlines or periods to create bullet points
    List<String> points =
        text
            .split(RegExp(r'[.\n]'))
            .where((point) => point.trim().isNotEmpty)
            .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:
          points.map((point) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "• ",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      point.trim(),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
    );
  }
}
