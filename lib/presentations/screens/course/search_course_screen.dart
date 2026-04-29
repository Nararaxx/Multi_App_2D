import 'package:billion_mobile/core/storage/local_storage.dart';
import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/presentations/screens/course/widgets/course_list_item.dart';
import 'package:billion_mobile/presentations/widgets/app_glass_button.dart';
import 'package:billion_mobile/presentations/widgets/empty_state_widget.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class SearchCourseScreen extends StatefulWidget {
  const SearchCourseScreen({super.key});

  @override
  State<SearchCourseScreen> createState() => _SearchCourseScreenState();
}

class _SearchCourseScreenState extends State<SearchCourseScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<String> _history = [];
  bool _isSearching = false;

  final List<Map<String, dynamic>> courses = const [
    {
      "title": "Japanese for Beginners: The Foundation (N5)",
      "description":
          "Start your journey with Hiragana, Katakana, and basic kanji. Master essential greetings and the core SOV sentence structure for daily life.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Foundational Japanese",
      "total_videos_count": 55,
      "teacher_name": "Sato Hiroshi",
    },
    {
      "title": "Intermediate Japanese: The Bridge to Fluency (N3)",
      "description":
          "Bridge the gap between basic and advanced. This course focuses on natural conversation flow, complex grammar patterns, and reading short essays.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Intermediate Japanese",
      "total_videos_count": 72,
      "teacher_name": "Tanaka Yuki",
    },
    {
      "title": "Mastering Business Japanese & Keigo",
      "description":
          "Navigate the professional world in Japan. Learn essential honorifics (Keigo), email etiquette, and how to conduct yourself in formal meetings.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Professional Japanese",
      "total_videos_count": 48,
      "teacher_name": "Yamamoto Kenji",
    },
    {
      "title": "Advanced Kanji Mastery (N2-N1)",
      "description":
          "Dive into the world of 2,000+ kanji. Explore radicals, compound words (Jukugo), and reading strategies for newspapers and academic journals.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Kanji & Literacy",
      "total_videos_count": 90,
      "teacher_name": "Ito Minami",
    },
    {
      "title": "Japanese Culture & Real-World Listening",
      "description":
          "Improve your listening through immersion. Analyze dialects, pop culture references, and listen to native speakers in various social contexts.",
      "image":
          "https://images.unsplash.com/photo-1589395937658-0557e7d89fad?q=80&w=1412&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "category_name": "Conversation & Culture",
      "total_videos_count": 35,
      "teacher_name": "Chef Sarah Jenkins",
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _loadHistory() {
    setState(() {
      _history = LocalStorage.getSearchHistory();
    });
  }

  void _handleSearch(String query) async {
    if (query.trim().isEmpty) return;
    await LocalStorage.saveSearchKeyword(query.trim());
    _loadHistory();
    _focusNode.unfocus();
    setState(() {
      _isSearching = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70.0),
        child: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: _buildSearchField(textTheme),
          actions: [
            if (!_isSearching) ...[
              AppGlassButton(
                child: IconButton(
                  icon: Icon(
                    PhosphorIcons.slidersHorizontal(),
                    size: 20,
                    color: Colors.black,
                  ),
                  onPressed: () {},
                ),
              ),
              SizedBox(width: 8),
            ],
          ],
        ),
      ),
      body: GestureDetector(
        onTap: () => _focusNode.unfocus(),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _isSearching
              ? _buildSearchResults()
              : _buildRecentSearches(textTheme),
        ),
      ),
    );
  }

  Widget _buildSearchField(TextTheme textTheme) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _searchController,
        focusNode: _focusNode,
        onSubmitted: _handleSearch,
        textInputAction: TextInputAction.search,
        textAlignVertical: TextAlignVertical.center,
        style: textTheme.bodyMedium,
        decoration: InputDecoration(
          hintText: "Search courses...",
          hintStyle: textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
            letterSpacing: .1,
          ),
          prefixIcon: Icon(PhosphorIcons.magnifyingGlass(), size: 18),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: Icon(PhosphorIcons.x(), size: 16),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _isSearching = false);
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        onChanged: (v) => setState(() {}),
      ),
    );
  }

  // --- Search Results List ---
  Widget _buildSearchResults() {
    final filteredCourses = courses
        .where(
          (c) => c['title'].toString().toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ),
        )
        .toList();

    if (filteredCourses.isEmpty) {
      return EmptyStateWidget(
        icon: PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.light),
        title: "No Results Found",
        description:
            "We couldn't find any courses matching \"${_searchController.text}\". Try a different keyword.",
      );
    }
    return ListView.builder(
      key: const ValueKey("results"),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 2),
          child: CourseListItem(course: courses[index], onTap: () {}),
        );
      },
    );
  }

  // --- Recent History UI ---
  Widget _buildRecentSearches(TextTheme textTheme) {
    if (_history.isEmpty) {
      return EmptyStateWidget(
        icon: PhosphorIcons.clockCounterClockwise(),
        title: "No Search History",
        description:
            "Your recent searches will appear here. Start exploring our Japanese courses!",
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recent History",
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () async {
                  await LocalStorage.clearSearchHistory();
                  _loadHistory();
                },
                child: const Text(
                  "Clear All",
                  style: TextStyle(color: Colors.red, fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _history
                .map((keyword) => _buildHistoryChip(keyword))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryChip(String label) {
    return ActionChip(
      label: Text(label),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      backgroundColor: Colors.grey.shade100,
      side: BorderSide(color: Colors.grey.shade200),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      onPressed: () {
        _searchController.text = label;
        _handleSearch(label);
      },
    );
  }
}
