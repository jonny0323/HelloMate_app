import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

const kMajors = [
  '컴퓨터공학부',
  '소프트웨어학과',
  '정보통신공학전공',
  '지능형로봇학과',
  '데이터사이언스전공',
  '인공지능학과',
  '경영정보시스템전공',
  '시각디자인학과',
  '전자공학부',
  '기계공학부',
  '경영학부',
  '국어국문학과',
  '영어영문학과',
  '화학공학과',
  '건축학부',
];

class MajorSearchScreen extends StatefulWidget {
  final String? initialMajor;
  const MajorSearchScreen({super.key, this.initialMajor});

  @override
  State<MajorSearchScreen> createState() => _MajorSearchScreenState();
}

class _MajorSearchScreenState extends State<MajorSearchScreen> {
  final _searchController = TextEditingController();
  String? _selected;
  List<String> _results = kMajors;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialMajor;
    _searchController.addListener(() {
      final q = _searchController.text.trim();
      setState(() {
        _results = q.isEmpty ? kMajors : kMajors.where((m) => m.contains(q)).toList();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('전공 검색'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: '전공을 선택하거나 검색하세요',
                  prefixIcon: Icon(Icons.search_rounded, color: AppColors.textTertiary),
                ),
              ),
            ),
            Expanded(
              child: _results.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: const BoxDecoration(color: AppColors.chipGrey, shape: BoxShape.circle),
                            child: const Icon(Icons.search_off_rounded, size: 32, color: AppColors.textTertiary),
                          ),
                          const SizedBox(height: 16),
                          const Text('검색 결과가 없어요', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 6),
                          const Text('찾으시는 전공이 없으신가요?', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      itemCount: _results.length,
                      itemBuilder: (context, i) {
                        final m = _results[i];
                        final selected = m == _selected;
                        return Material(
                          color: selected ? AppColors.mintBg : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => setState(() => _selected = m),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                              child: Text(
                                m,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                                  color: selected ? AppColors.primaryDark : AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton(
                onPressed: _selected == null ? null : () => Navigator.of(context).pop(_selected),
                child: const Text('선택 완료'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
