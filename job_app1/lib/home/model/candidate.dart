class Candidate {
  final String name;
  final String jobTitle;
  final String imagePath;
  final String cv;
  final String plan;
  bool isSelected;
  int voteCount;
  final String voteListName;

  Candidate({
    required this.name,
    required this.jobTitle,
    required this.imagePath,
    required this.cv,
    required this.plan,
    this.isSelected = false,
    this.voteCount = 0,
    required this.voteListName,
  });
}

class VoteList {
  final String name;
  final String logoPath;
  final List<String> goals;
  final List<Candidate> candidates;
  bool isVoted;

  VoteList({
    required this.name,
    required this.logoPath,
    required this.goals,
    required this.candidates,
    this.isVoted = false,
  });
}
