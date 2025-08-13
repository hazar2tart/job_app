import 'package:flutter/material.dart';

import 'package:vote_app/home/model/candidate.dart';

class VoteProvider extends ChangeNotifier {
  bool hasVotedFor(Candidate candidate) {
    return votedCandidates.any((c) => c.name == candidate.name);
  }

  // بيانات القوائم
  final List<VoteList> _voteLists = [
    VoteList(
      name: 'نسيج',
      logoPath: 'assets/images/logo_2.png',
      goals: [
        'تحسين البنية التحتية',
        'تمكين الشباب',
        'رقمنة الخدمات البلدية',
        'تعزيز الشفافية والمساءلة',
        'دعم التعليم المهني والتقني',
        'تحقيق التنمية المستدامة',
      ],
      candidates: [
        Candidate(
          name: 'صفوان',
          jobTitle: 'مهندس تخطيط عمراني',
          imagePath: 'assets/images/safwan.png',
          cv: '''
- دكتوراه في التخطيط الحضري من جامعة باريس.
- خبرة 15 سنة في تطوير المدن الذكية.
- مستشار سابق في وزارة الأشغال.
- مؤسس مبادرة "مدينتي الخضراء".
''',
          plan: '''
- تطوير البنية التحتية.
- دعم المشاريع الناشئة.
- تحسين الخدمات الصحية والتعليمية.
''',
          voteCount: 25,
          voteListName: "نسيج",
        ),
        Candidate(
          name: 'كرم',
          jobTitle: 'مطور برمجيات',
          imagePath: 'assets/images/person_5.png',
          cv: '''
- مهندس برمجيات في شركة ناشئة.
- متخصص في التحول الرقمي.
''',
          plan: '''
- رقمنة خدمات البلدية.
- تطوير تطبيقات تفاعلية للمواطنين.
''',
          voteCount: 16,
          voteListName: "نسيج",
        ),
        Candidate(
          name: 'نادر',
          jobTitle: 'إعلامي',
          imagePath: 'assets/images/pesron_4.png',
          cv: '''
- صحفي ومقدم برامج في قناة محلية.
- ناشط في مبادرات الشفافية.
''',
          plan: '''
- تسليط الضوء على قضايا الناس.
- تعزيز التواصل بين المواطن والبلدية.
''',
          voteCount: 13,
          voteListName: "نسيج",
        ),
        Candidate(
          name: 'وسيم',
          jobTitle: 'مقاول مدني',
          imagePath: 'assets/images/person_2.png',
          cv: '''
- خبرة 20 سنة في مشاريع البنى التحتية.
- مؤسس شركة إعمار الجنوب.
''',
          plan: '''
- تعبيد الطرقات الداخلية.
- تطوير شبكات الصرف الصحي.
''',
          voteCount: 12,
          voteListName: "نسيج",
        ),
        Candidate(
          name: 'رامز',
          jobTitle: 'مدرّب أعمال',
          imagePath: 'assets/images/person_1.png',
          cv: '''
- مدرّب معتمد في تطوير المشاريع الصغيرة.
- شريك في حاضنة أعمال محلية.
''',
          plan: '''
- دعم المشاريع الصغيرة.
- ورش تدريب مجانية للشباب.
''',
          voteCount: 11,
          voteListName: "نسيج",
        ),
      ],
    ),

    VoteList(
      name: 'حراس المدينة',
      logoPath: 'assets/images/logo3.png',
      goals: [
        'محاربة الفساد',
        'تعزيز الأمن المجتمعي',
        'دعم الصحة والتعليم',
        'حماية البيئة',
      ],
      candidates: [
        Candidate(
          name: 'جواد',
          jobTitle: 'طبيب طوارئ',
          imagePath: 'assets/images/person_2.png',
          cv: '''
- اختصاصي طب طوارئ من الجامعة الأميركية.
- مدير مركز الرعاية الصحية في البلدة.
''',
          plan: '''
- تطوير المركز الصحي البلدي.
- دعم الفئات الفقيرة بالعلاج المجاني.
''',
          voteCount: 22,
          voteListName: "حراس المدينة",
        ),
        Candidate(
          name: 'فادي',
          jobTitle: 'محاسب قانوني',
          imagePath: 'assets/images/person_1.png',
          cv: '''
- محاسب معتمد منذ 10 سنوات.
- خبير في الشفافية المالية.
''',
          plan: '''
- مراقبة الإنفاق البلدي.
- تقديم تقارير دورية للمواطنين.
''',
          voteCount: 17,
          voteListName: "حراس المدينة",
        ),
        Candidate(
          name: 'زاهر',
          jobTitle: 'رياضي محترف',
          imagePath: 'assets/images/person_2.png',
          cv: '''
- لاعب كرة سلة سابق في منتخب لبنان.
- مؤسس أكاديمية رياضية.
''',
          plan: '''
- بناء ملاعب عامة.
- برامج رياضية مجانية للأطفال.
''',
          voteCount: 13,
          voteListName: "حراس المدينة",
        ),
        Candidate(
          name: 'علي',
          jobTitle: 'مدير مدرسة',
          imagePath: 'assets/images/pesron_4.png',
          cv: '''
- مدير ثانوية رسمية منذ 12 سنة.
- ناشط في تطوير المناهج المدرسية.
''',
          plan: '''
- تحسين جودة التعليم الرسمي.
- تجهيز المدارس بالأدوات الحديثة.
''',
          voteCount: 14,
          voteListName: "حراس المدينة",
        ),
        Candidate(
          name: 'كريم',
          jobTitle: 'محامٍ',
          imagePath: 'assets/images/person_5.png',
          cv: '''
- محامٍ منذ 15 سنة.
- خبير في قانون البلديات.
''',
          plan: '''
- مراقبة قانونية لأداء المجلس البلدي.
- إتاحة الاستشارات القانونية المجانية.
''',
          voteCount: 15,
          voteListName: "حراس المدينة",
        ),
      ],
    ),
  ];

  String _userName = '';

  String get userName => _userName;

  void setUserName(String name) {
    _userName = name;
    notifyListeners();
  }

  VoteList? selectedList;
  bool isListVoted = false;
  int maxIndividualVotes = 22;
  String _searchQuery = '';

  // الوصول إلى القوائم
  List<VoteList> get voteLists => _voteLists;

  // البحث
  String get searchQuery => _searchQuery;
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  int getAllTotalVotes() {
    return allCandidates.fold(0, (sum, candidate) => sum + candidate.voteCount);
  }

  Candidate getCandidateByName(String name) {
    return allCandidates.firstWhere((c) => c.name == name);
  }

  // المرشحون المدمجون
  List<Candidate> get allCandidates =>
      _voteLists.expand((list) => list.candidates).toList();

  // نتائج البحث
  List<VoteList> get filteredLists =>
      _voteLists.where((list) => list.name.contains(_searchQuery)).toList();

  List<Candidate> get filteredPersons =>
      allCandidates
          .where(
            (candidate) =>
                candidate.name.contains(_searchQuery) ||
                candidate.jobTitle.contains(_searchQuery),
          )
          .toList();

  // التصويت لقائمة كاملة
  void addVote() {
    if (selectedList == null || selectedList!.isVoted) return;
    for (var candidate in selectedList!.candidates) {
      candidate.voteCount += 1;
    }
    selectedList!.isVoted = true;
    notifyListeners();
  }

  final List<Candidate> _votedCandidates = [];

  List<Candidate> get votedCandidates => _votedCandidates;
  // التصويت لمرشح فردي
  void voteForCandidate(Candidate candidate) {
    for (var list in _voteLists) {
      if (list.name == candidate.voteListName) {
        final target = list.candidates.firstWhere(
          (c) => c.name == candidate.name,
          orElse: () => throw Exception("المرشح غير موجود"),
        );
        target.voteCount++;

        // إضافة المرشح للقائمة إذا لم يكن موجوداً مسبقاً
        if (!_votedCandidates.any((c) => c.name == candidate.name)) {
          _votedCandidates.add(target);
        }

        notifyListeners();
        return;
      }
    }
  }

  // إضافة قائمة جديدة (اختياري)
  void addVoteList(VoteList list) {
    _voteLists.add(list);
    notifyListeners();
  }

  // نتائج التصويت بصيغة منظمة
  // Map<String, List<Map<String, dynamic>>> getAllCandidateVotes() {
  //   Map<String, List<Map<String, dynamic>>> result = {};
  //   for (var list in _voteLists) {
  //     result[list.name] =
  //         list.candidates
  //             .map((c) => {'name': c.name, 'votes': c.voteCount})
  //             .toList();
  //   }
  //   return result;
  // }
  Map<String, List<Map<String, dynamic>>> getAllCandidateVotes() {
    Map<String, List<Map<String, dynamic>>> result = {};
    for (var list in _voteLists) {
      result[list.name] =
          list.candidates
              .map(
                (c) => {
                  'name': c.name,
                  'votes': c.voteCount,
                  'imagePath': c.imagePath, // أضفنا هذا السطر
                  'listName': list.name,
                  'logoPath': list.logoPath,
                },
              )
              .toList();
    }
    return result;
  }

  // تحديد القائمة الحالية
  void selectList(VoteList list) {
    selectedList = list;
    notifyListeners();
  }

  // التصويت للقائمة المحددة
  void voteForList() {
    if (selectedList != null && !isListVoted) {
      isListVoted = true;
      selectedList!.isVoted = true;
      notifyListeners();
    }
  }

  // تحديد/إلغاء تحديد مرشح فردي
  void toggleCandidateSelection(Candidate candidate) {
    if (isListVoted || selectedList == null) return;

    int selectedCount =
        selectedList!.candidates.where((c) => c.isSelected).length;
    if (candidate.isSelected) {
      candidate.isSelected = false;
    } else {
      if (selectedCount < maxIndividualVotes) {
        candidate.isSelected = true;
      }
    }
    notifyListeners();
  }

  // عدد المرشحين المحددين
  int getSelectedCandidatesCount() {
    return selectedList?.candidates.where((c) => c.isSelected).length ?? 0;
  }

  // حساب نتائج التصويت (بالنسب المئوية)
  Map<String, double> calculateResults() {
    Map<String, double> results = {};

    for (var list in _voteLists) {
      int votes =
          list.isVoted
              ? list.candidates.length
              : list.candidates.where((c) => c.isSelected).length;
      results[list.name] = votes.toDouble();
    }

    if (results.isNotEmpty) {
      double totalVotes = results.values.reduce((a, b) => a + b);
      results.updateAll((key, value) => (value / totalVotes) * 100);
    }

    return results;
  }
}
