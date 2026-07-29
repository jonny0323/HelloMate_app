import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../models/mock_data.dart';
import '../../widgets/common_widgets.dart';
import 'notice_detail_screen.dart';

class NoticeListScreen extends StatefulWidget {
  const NoticeListScreen({super.key});

  @override
  State<NoticeListScreen> createState() => _NoticeListScreenState();
}

class _NoticeListScreenState extends State<NoticeListScreen> {
  String _filter = '전체';
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final categories = ['전체', '국제교류처', '학생처', '장학처'];
    final query = _searchController.text.trim();
    final filtered = MockData.notices.where((n) {
      final matchCategory = _filter == '전체' || n.category == _filter;
      final matchQuery = query.isEmpty || n.title.contains(query);
      return matchCategory && matchQuery;
    }).toList();

    return Scaffold(
      appBar: const BackTitleBar(title: '전체 공지사항'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: '검색어를 입력하세요',
                suffixIcon: Icon(Icons.search_rounded, color: AppColors.textTertiary),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (ctx, i) {
                final c = categories[i];
                final selected = c == _filter;
                return ChoiceChip(
                  label: Text(c),
                  selected: selected,
                  onSelected: (_) => setState(() => _filter = c),
                  selectedColor: AppColors.primaryDark,
                  backgroundColor: AppColors.chipGrey,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                  shape: StadiumBorder(side: BorderSide(color: selected ? AppColors.primaryDark : Colors.transparent)),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              itemCount: filtered.length,
              itemBuilder: (ctx, i) => _card(filtered[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(Notice n) {
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => NoticeDetailScreen(notice: n)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(n.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800))),
                StatusBadge(label: n.category, filled: false),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.textTertiary),
                const SizedBox(width: 4),
                Text(n.date, style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
              ],
            ),
            const SizedBox(height: 8),
            Text(n.summary, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.4)),
          ],
        ),
      ),
    );
  }
}
