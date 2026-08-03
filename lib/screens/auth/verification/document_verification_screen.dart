import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';
import 'document_verification_progress_screen.dart';

const _kDocTypes = [
  ('학생증\n(모바일 포함)', Icons.badge_outlined),
  ('재학증명서', Icons.description_outlined),
  ('입학허가서', Icons.school_outlined),
  ('성적증명서', Icons.assignment_outlined),
];

class DocumentVerificationScreen extends StatefulWidget {
  final AuthAccount account;
  const DocumentVerificationScreen({super.key, required this.account});

  @override
  State<DocumentVerificationScreen> createState() => _DocumentVerificationScreenState();
}

class _DocumentVerificationScreenState extends State<DocumentVerificationScreen> {
  XFile? _photo;
  String _selectedType = _kDocTypes.first.$1;

  Future<void> _pickPhoto() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('카메라로 촬영'),
              onTap: () => Navigator.of(context).pop(ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('갤러리에서 선택'),
              onTap: () => Navigator.of(context).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    final picked = await ImagePicker().pickImage(source: source, imageQuality: 85);
    if (picked != null) setState(() => _photo = picked);
  }

  void _submit() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DocumentVerificationProgressScreen(account: widget.account)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '서류 인증'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('학생 인증 서류 제출해 주세요.', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    const Text('정확한 정보를 위해 서류 전체가 나오도록 촬영해주세요.',
                        style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary)),
                    const SizedBox(height: 20),
                    _PhotoUploadBox(photo: _photo, onTap: _pickPhoto, onRetake: _pickPhoto, onDelete: () => setState(() => _photo = null)),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('인증 가능한 서류', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: AppColors.chipGrey, borderRadius: BorderRadius.circular(20)),
                          child: const Text('최근 3개월 이내', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 2.6,
                      children: _kDocTypes.map((t) {
                        final selected = t.$1 == _selectedType;
                        return InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => setState(() => _selectedType = t.$1),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: selected ? AppColors.mintBg : Colors.white,
                              border: Border.all(color: selected ? AppColors.primary : AppColors.border),
                            ),
                            child: Row(
                              children: [
                                Icon(t.$2, size: 20, color: selected ? AppColors.primaryDark : AppColors.textSecondary),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    t.$1,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                                      color: selected ? AppColors.primaryDark : AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppColors.scaffoldGrey, borderRadius: BorderRadius.circular(14)),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('인증 유의사항', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
                          SizedBox(height: 10),
                          _Bullet('빛 반사가 없는 밝은 곳에서 촬영해주세요.'),
                          SizedBox(height: 6),
                          _Bullet('이름, 학교명, 학번이 선명하게 보여야 합니다.'),
                          SizedBox(height: 6),
                          _Bullet('주민등록번호 뒷자리는 포스트잇 등으로 가려주세요.'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton(
                onPressed: _photo == null ? null : _submit,
                child: const Text('인증 요청 보내기'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhotoUploadBox extends StatelessWidget {
  final XFile? photo;
  final VoidCallback onTap;
  final VoidCallback onRetake;
  final VoidCallback onDelete;

  const _PhotoUploadBox({required this.photo, required this.onTap, required this.onRetake, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (photo == null) {
      return InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.mintBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primaryLight, style: BorderStyle.solid),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.camera_alt_rounded, color: AppColors.primaryDark, size: 26),
              ),
              const SizedBox(height: 14),
              const Text('서류 사진 추가', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.primaryDark)),
              const SizedBox(height: 4),
              const Text('카메라로 촬영하거나 사진을 선택하세요', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            ],
          ),
        ),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          SizedBox(
            height: 200,
            width: double.infinity,
            child: Image.file(File(photo!.path), fit: BoxFit.cover),
          ),
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.55), borderRadius: BorderRadius.circular(20)),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle_rounded, size: 14, color: AppColors.primaryLight),
                  SizedBox(width: 4),
                  Text('업로드 완료', style: TextStyle(fontSize: 11.5, color: Colors.white, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            right: 12,
            child: Row(
              children: [
                _overlayButton(icon: Icons.refresh_rounded, label: '다시 촬영', onTap: onRetake),
                const SizedBox(width: 8),
                _overlayIconButton(icon: Icons.delete_outline_rounded, onTap: onDelete),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _overlayButton({required IconData icon, required String label, required VoidCallback onTap}) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: AppColors.textPrimary),
              const SizedBox(width: 5),
              Text(label, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _overlayIconButton({required IconData icon, required VoidCallback onTap}) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, size: 16, color: Colors.red),
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 5),
          child: Icon(Icons.circle, size: 4, color: AppColors.textSecondary),
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary, height: 1.5))),
      ],
    );
  }
}
