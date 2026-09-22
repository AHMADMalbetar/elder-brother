import 'dart:io';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/security/sensitive_content_guard.dart';
import '../../../core/theme/app_colors.dart';
import '../../downloads/data/models/downloaded_media_record.dart';
import '../../downloads/data/security/pdf_password_cipher.dart';
import '../../downloads/data/source/downloads_local_data_source.dart';
import '../../study_space/data/models/study_file_record.dart';
import '../../study_space/data/study_space_repository.dart';

class CoursePdfViewerParam {
  const CoursePdfViewerParam({this.mediaKey, this.studyFileId});

  final String? mediaKey;
  final int? studyFileId;

  const CoursePdfViewerParam.studyFile({required int fileId})
    : mediaKey = null,
      studyFileId = fileId;
}

@AutoRoutePage(path: '/course-pdf-viewer')
class CoursePdfViewerScreen extends StatelessWidget {
  const CoursePdfViewerScreen({super.key, this.param});

  final CoursePdfViewerParam? param;

  @override
  Widget build(BuildContext context) {
    return SensitiveContentGuard(child: _CoursePdfViewerContent(param: param));
  }
}

class _CoursePdfViewerContent extends StatefulWidget {
  const _CoursePdfViewerContent({this.param});

  final CoursePdfViewerParam? param;

  @override
  State<_CoursePdfViewerContent> createState() => _CoursePdfViewerScreenState();
}

class _CoursePdfViewerScreenState extends State<_CoursePdfViewerContent> {
  final PdfViewerController _controller = PdfViewerController();
  final DownloadsLocalDataSource _localDataSource =
      getIt<DownloadsLocalDataSource>();
  final PdfPasswordCipher _passwordCipher = getIt<PdfPasswordCipher>();
  final StudySpaceRepository _studySpaceRepository =
      getIt<StudySpaceRepository>();

  DownloadedMediaRecord? _record;
  StudyFileRecord? _studyFile;
  String? _path;
  String? _title;
  String? _password;
  String? _errorMessage;
  bool _loading = true;
  bool _saving = false;
  final ValueNotifier<PdfAnnotationMode> _annotationMode = ValueNotifier(
    PdfAnnotationMode.none,
  );

  @override
  void initState() {
    super.initState();
    _loadPdf();
  }

  Future<void> _loadPdf() async {
    final studyFileId = widget.param?.studyFileId;
    if (studyFileId != null) {
      await _loadStudySpacePdf(studyFileId);
      return;
    }
    final mediaKey = widget.param?.mediaKey;
    if (mediaKey == null || mediaKey.isEmpty) {
      setState(() {
        _errorMessage = 'downloads.file_missing'.tr();
        _loading = false;
      });
      return;
    }

    try {
      final record = await _localDataSource.getByMediaKey(mediaKey);
      final path = record == null
          ? null
          : await _localDataSource.resolveLocalPath(record);
      if (record == null ||
          path == null ||
          !await File(path).exists() ||
          !record.isPdf) {
        setState(() {
          _errorMessage = 'downloads.file_missing'.tr();
          _loading = false;
        });
        return;
      }

      String? password;
      if (record.hasEncryptedPassword) {
        password = await _passwordCipher.decrypt(record);
        if (password == null) {
          setState(() {
            _errorMessage = 'downloads.pdf_password_unavailable'.tr();
            _loading = false;
          });
          return;
        }
      }

      if (!mounted) return;
      setState(() {
        _record = record;
        _path = path;
        _password = password;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'downloads.pdf_password_unavailable'.tr();
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    _annotationMode.dispose();
    super.dispose();
  }

  Future<void> _loadStudySpacePdf(int fileId) async {
    try {
      final record = await _studySpaceRepository.getFile(fileId);
      final path = await _studySpaceRepository.resolveFilePath(record);
      if (!record.isPdf || !await File(path).exists()) {
        if (!mounted) return;
        setState(() {
          _errorMessage = 'downloads.file_missing'.tr();
          _loading = false;
        });
        return;
      }
      if (!mounted) return;
      setState(() {
        _studyFile = record;
        _path = path;
        _title = record.originalName;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'downloads.file_missing'.tr();
        _loading = false;
      });
    }
  }

  Future<void> _saveDocument() async {
    final path = _path;
    final record = _record;
    final studyFile = _studyFile;
    if (path == null || (record == null && studyFile == null) || _saving) {
      return;
    }
    setState(() => _saving = true);
    try {
      final bytes = await _controller.saveDocument();
      await File(path).writeAsBytes(bytes, flush: true);
      if (record != null) {
        record.sizeBytes = bytes.length;
        record.updatedAt = DateTime.now();
        await _localDataSource.put(record);
      } else if (studyFile != null) {
        studyFile.sizeBytes = bytes.length;
        studyFile.updatedAt = DateTime.now();
        await _studySpaceRepository.saveFile(studyFile);
      }
      if (!mounted) return;
      AppToast.showToast(
        context: context,
        message: 'downloads.pdf_saved'.tr(),
        type: ToastificationType.success,
      );
    } catch (_) {
      if (!mounted) return;
      AppToast.showToast(
        context: context,
        message: 'downloads.pdf_save_failed'.tr(),
        type: ToastificationType.error,
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _setAnnotationMode(PdfAnnotationMode mode) {
    final next = _annotationMode.value == mode ? PdfAnnotationMode.none : mode;
    _controller.annotationMode = next;
    // Keep toolbar state local so changing annotation mode does not rebuild the
    // PDF viewer or interrupt an active scroll/zoom gesture.
    _annotationMode.value = next;
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final title = _title ?? _record?.title ?? _record?.originalName ?? '';
    final isLandscapePhone = _isLandscapePhone(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(title.isEmpty ? 'downloads.pdf_title'.tr() : title),
        actions: [
          if (_saving)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else
            IconButton(
              tooltip: 'downloads.save'.tr(),
              onPressed: _saveDocument,
              icon: const Icon(Icons.save_outlined),
            ),
        ],
        bottom: isLandscapePhone
            ? null
            : PreferredSize(
                preferredSize: const Size.fromHeight(48),
                child: _buildAnnotationToolbar(axis: Axis.horizontal),
              ),
      ),
      backgroundColor: colors.surfaceContainer,
      body: _buildReaderBody(isLandscapePhone),
    );
  }

  bool _isLandscapePhone(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return mediaQuery.orientation == Orientation.landscape &&
        mediaQuery.size.shortestSide < 600;
  }

  Widget _buildReaderBody(bool isLandscapePhone) {
    return SafeArea(
      top: false,
      child: Directionality(
        textDirection: Directionality.of(context),
        child: Row(
          children: [
            if (isLandscapePhone)
              SizedBox(
                width: 56,
                child: _buildAnnotationToolbar(axis: Axis.vertical),
              ),
            Expanded(
              key: const ValueKey('pdf-viewer-slot'),
              child: _buildBody(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnnotationToolbar({required Axis axis}) {
    return ValueListenableBuilder<PdfAnnotationMode>(
      valueListenable: _annotationMode,
      builder: (context, selectedMode, _) => _PdfAnnotationToolbar(
        axis: axis,
        selectedMode: selectedMode,
        onSelect: _setAnnotationMode,
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    final error = _errorMessage;
    if (error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(error, textAlign: TextAlign.center),
        ),
      );
    }
    final path = _path;
    if (path == null) return const SizedBox.shrink();

    return SfPdfViewer.file(
      File(path),
      controller: _controller,
      password: _password,
      canShowPasswordDialog: true,
      canShowSignaturePadDialog: true,
      pageLayoutMode: PdfPageLayoutMode.continuous,
      scrollDirection: PdfScrollDirection.vertical,
    );
  }
}

class _PdfAnnotationToolbar extends StatelessWidget {
  const _PdfAnnotationToolbar({
    required this.axis,
    required this.selectedMode,
    required this.onSelect,
  });

  final Axis axis;
  final PdfAnnotationMode selectedMode;
  final ValueChanged<PdfAnnotationMode> onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isVertical = axis == Axis.vertical;
    return Material(
      color: colors.surface,
      child: SizedBox(
        width: isVertical ? 56 : double.infinity,
        height: isVertical ? double.infinity : 48,
        child: ListView(
          scrollDirection: axis,
          padding: EdgeInsets.symmetric(
            horizontal: isVertical ? 4 : 8,
            vertical: isVertical ? 8 : 0,
          ),
          children: [
            _AnnotationButton(
              icon: Icons.highlight_outlined,
              tooltipKey: 'downloads.pdf_highlight',
              selected: selectedMode == PdfAnnotationMode.highlight,
              onPressed: () => onSelect(PdfAnnotationMode.highlight),
            ),
            _AnnotationButton(
              icon: Icons.format_underlined,
              tooltipKey: 'downloads.pdf_underline',
              selected: selectedMode == PdfAnnotationMode.underline,
              onPressed: () => onSelect(PdfAnnotationMode.underline),
            ),
            _AnnotationButton(
              icon: Icons.strikethrough_s_outlined,
              tooltipKey: 'downloads.pdf_strike',
              selected: selectedMode == PdfAnnotationMode.strikethrough,
              onPressed: () => onSelect(PdfAnnotationMode.strikethrough),
            ),
            _AnnotationButton(
              icon: Icons.draw_outlined,
              tooltipKey: 'downloads.pdf_squiggly',
              selected: selectedMode == PdfAnnotationMode.squiggly,
              onPressed: () => onSelect(PdfAnnotationMode.squiggly),
            ),
            _AnnotationButton(
              icon: Icons.sticky_note_2_outlined,
              tooltipKey: 'downloads.pdf_note',
              selected: selectedMode == PdfAnnotationMode.stickyNote,
              onPressed: () => onSelect(PdfAnnotationMode.stickyNote),
            ),
            _AnnotationButton(
              icon: Icons.pan_tool_alt_outlined,
              tooltipKey: 'downloads.pdf_pan',
              selected: selectedMode == PdfAnnotationMode.none,
              onPressed: () => onSelect(PdfAnnotationMode.none),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnnotationButton extends StatelessWidget {
  const _AnnotationButton({
    required this.icon,
    required this.tooltipKey,
    required this.selected,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltipKey;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: IconButton(
        tooltip: tooltipKey.tr(),
        onPressed: onPressed,
        style: IconButton.styleFrom(
          foregroundColor: selected ? colors.onPrimary : colors.primary,
          backgroundColor: selected ? colors.primary : Colors.transparent,
        ),
        icon: Icon(icon),
      ),
    );
  }
}
