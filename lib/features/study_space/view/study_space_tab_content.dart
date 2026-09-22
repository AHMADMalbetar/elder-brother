import 'dart:io';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;

import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../auth/domain/auth_session.dart';
import '../../courses/view/course_pdf_viewer_screen.dart';
import '../data/models/study_file_record.dart';
import '../data/study_space_exceptions.dart';
import '../domain/picked_study_file.dart';
import '../domain/study_space_models.dart';
import 'manager/bloc/study_space_bloc.dart';

class StudySpaceTabContent extends StatelessWidget {
  const StudySpaceTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<StudySpaceBloc>()..add(StudySpaceStarted()),
      child: const _StudySpaceView(),
    );
  }
}

class _StudySpaceView extends StatelessWidget {
  const _StudySpaceView();

  static const _modalExitDelay = Duration(milliseconds: 250);

  @override
  Widget build(BuildContext context) {
    return BlocListener<StudySpaceBloc, StudySpaceState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage &&
          current.errorMessage != null,
      listener: (context, state) {
        _showMessage(context, state.errorMessage!, isError: true);
      },
      child: Scaffold(
        appBar: AppBar(title: Text('study_space.title'.tr())),
        body: const _StudySpaceBody(),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddMenu(context),
          icon: const Icon(Icons.add),
          label: Text('study_space.add'.tr()),
        ),
      ),
    );
  }

  static Future<void> _showAddMenu(BuildContext context) async {
    var isClosing = false;
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) {
        void close(String value) {
          if (isClosing) return;
          isClosing = true;
          Navigator.of(sheetContext).pop(value);
        }

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.create_new_folder_outlined),
                  title: Text('study_space.create_category'.tr()),
                  onTap: () => close('category'),
                ),
                ListTile(
                  leading: const Icon(Icons.attach_file),
                  title: Text('study_space.add_files'.tr()),
                  onTap: () => close('files'),
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library_outlined),
                  title: Text('study_space.add_images'.tr()),
                  onTap: () => close('images'),
                ),
              ],
            ),
          ),
        );
      },
    );
    if (!context.mounted || action == null) return;
    // Navigator futures complete when the pop starts, while the modal route
    // is still running its reverse animation. Do not mutate the page tree
    // until that route has finished leaving the overlay.
    await _waitForModalExit();
    if (!context.mounted) return;
    if (action == 'category') {
      final name = await _showCategoryNameDialog(context);
      if (!context.mounted || name == null) return;
      context.read<StudySpaceBloc>().add(CreateStudyCategoryRequested(name));
      return;
    }
    final files = action == 'files' ? await _pickFiles() : await _pickImages();
    if (!context.mounted || files.isEmpty) return;
    await _importBatch(context, files);
  }

  static Future<List<PickedStudyFile>> _pickFiles() async {
    final files = await openFiles();
    return [
      for (final file in files)
        PickedStudyFile(
          originalName: file.name,
          sizeBytes: await file.length(),
          sourcePath: file.path,
          mimeType: file.mimeType ?? _mimeTypeForName(file.name),
        ),
    ];
  }

  static Future<List<PickedStudyFile>> _pickImages() async {
    final images = await ImagePicker().pickMultiImage();
    final result = <PickedStudyFile>[];
    for (final image in images) {
      result.add(
        PickedStudyFile(
          originalName: image.name,
          sizeBytes: await image.length(),
          sourcePath: image.path,
          mimeType: _mimeTypeForName(image.name),
        ),
      );
    }
    return result;
  }

  static String? _mimeTypeForName(String name) {
    switch (p.extension(name).toLowerCase()) {
      case '.pdf':
        return 'application/pdf';
      case '.doc':
        return 'application/msword';
      case '.docx':
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      case '.xls':
        return 'application/vnd.ms-excel';
      case '.xlsx':
        return 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
      case '.jpg':
      case '.jpeg':
        return 'image/jpeg';
      case '.png':
        return 'image/png';
      case '.gif':
        return 'image/gif';
      case '.webp':
        return 'image/webp';
      default:
        return null;
    }
  }

  static Future<void> _importBatch(
    BuildContext context,
    List<PickedStudyFile> files,
  ) async {
    final bloc = context.read<StudySpaceBloc>();
    final categoryId = await _showCategoryPicker(context, bloc);
    if (!context.mounted || categoryId == null) return;
    bloc.add(ImportStudyFilesRequested(files, categoryId));
  }

  static Future<String?> _showCategoryNameDialog(BuildContext context) async {
    final controller = TextEditingController();
    var isClosing = false;
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        void close([String? value]) {
          if (isClosing) return;
          isClosing = true;
          Navigator.of(dialogContext).pop(value);
        }

        return AlertDialog(
          title: Text('study_space.create_category'.tr()),
          content: TextField(
            controller: controller,
            autofocus: true,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              labelText: 'study_space.category_name'.tr(),
              hintText: 'study_space.category_name_hint'.tr(),
            ),
            onSubmitted: (_) => close(controller.text.trim()),
          ),
          actions: [
            TextButton(
              onPressed: close,
              child: Text('study_space.cancel'.tr()),
            ),
            FilledButton(
              onPressed: () => close(controller.text.trim()),
              child: Text('study_space.save'.tr()),
            ),
          ],
        );
      },
    );
    await _waitForModalExit();
    controller.dispose();
    return result?.isEmpty == true ? null : result;
  }

  static Future<int?> _showCategoryPicker(
    BuildContext context,
    StudySpaceBloc bloc,
  ) async {
    var categories = List<StudyCategorySummary>.of(bloc.state.categories);
    int? selected;
    var isClosing = false;
    final result = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        void close([int? value]) {
          if (isClosing) return;
          isClosing = true;
          Navigator.of(dialogContext).pop(value);
        }

        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: Text('study_space.choose_category'.tr()),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  initialValue: selected,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: 'study_space.category'.tr(),
                  ),
                  items: [
                    for (final category in categories)
                      DropdownMenuItem(
                        value: category.id,
                        child: Text(
                          category.name,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (value) => setState(() => selected = value),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    onPressed: () async {
                      final name = await _showCategoryNameDialog(context);
                      if (!context.mounted || name == null) return;
                      try {
                        final category = await bloc.createCategory(name);
                        if (!context.mounted) return;
                        setState(() {
                          categories = [
                            ...categories,
                            StudyCategorySummary(
                              record: category,
                              fileCount: 0,
                              lastUpdatedAt: category.updatedAt,
                            ),
                          ];
                          selected = category.id;
                        });
                      } catch (error) {
                        if (!context.mounted) return;
                        _showMessage(
                          context,
                          error is StudySpaceException
                              ? error.messageKey
                              : 'study_space.generic_error',
                          isError: true,
                        );
                      }
                    },
                    icon: const Icon(Icons.add),
                    label: Text('study_space.create_inside'.tr()),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: close,
                child: Text('study_space.cancel'.tr()),
              ),
              FilledButton(
                onPressed: selected == null ? null : () => close(selected),
                child: Text('study_space.import'.tr()),
              ),
            ],
          ),
        );
      },
    );
    await _waitForModalExit();
    return result;
  }

  static Future<void> _waitForModalExit() async {
    await Future<void>.delayed(_modalExitDelay);
  }

  static void _showMessage(
    BuildContext context,
    String key, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(key.tr()),
        backgroundColor: isError
            ? AppColors.of(context).error
            : AppColors.of(context).surfaceContainerHigh,
      ),
    );
  }
}

class _StudySpaceBody extends StatelessWidget {
  const _StudySpaceBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudySpaceBloc, StudySpaceState>(
      builder: (context, state) {
        if (!state.ownerAvailable || AuthSession.activeOwnerHash == null) {
          return const AppMotionSwitcher(
            child: KeyedSubtree(
              key: ValueKey('study-owner-unavailable'),
              child: _OwnerUnavailable(),
            ),
          );
        }
        if (state.status == BlocStatus.loading && state.categories.isEmpty) {
          return const AppMotionSwitcher(
            child: Center(
              key: ValueKey('study-loading'),
              child: CircularProgressIndicator(),
            ),
          );
        }
        if (state.status == BlocStatus.failed && state.categories.isEmpty) {
          return AppMotionSwitcher(
            child: KeyedSubtree(
              key: const ValueKey('study-error'),
              child: _ErrorState(
                onRetry: () {
                  context.read<StudySpaceBloc>().add(StudySpaceStarted());
                },
              ),
            ),
          );
        }
        if (state.categories.isEmpty) {
          return const AppMotionSwitcher(
            child: KeyedSubtree(
              key: ValueKey('study-empty'),
              child: _EmptyStudySpace(),
            ),
          );
        }
        return AppMotionSwitcher(
          child: RefreshIndicator(
            key: const ValueKey('study-content'),
            onRefresh: () async {
              context.read<StudySpaceBloc>().add(StudySpaceStarted());
            },
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.screenMargin,
                16,
                AppTheme.screenMargin,
                100,
              ),
              children: [
                Text(
                  'study_space.subtitle'.tr(),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.of(context).textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 620 ? 2 : 1;
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.categories.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: columns == 1 ? 2.35 : 1.65,
                      ),
                      itemBuilder: (context, index) => _CategoryCard(
                        key: ValueKey(state.categories[index].id),
                        category: state.categories[index],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({super.key, required this.category});

  final StudyCategorySummary category;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return AppPressable(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            final bloc = context.read<StudySpaceBloc>();
            bloc.add(StudyCategorySelected(category.id));
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => BlocProvider.value(
                  value: bloc,
                  child: _CategoryDetailsScreen(category: category),
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: colors.primaryContainer.withValues(
                    alpha: .2,
                  ),
                  foregroundColor: colors.primary,
                  child: const Icon(Icons.folder_outlined),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        category.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'study_space.files_count'.tr(
                          args: [category.fileCount.toString()],
                        ),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                      Text(
                        'study_space.updated_at'.tr(
                          args: [_formatDate(category.lastUpdatedAt)],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                _CategoryMenu(category: category),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryMenu extends StatelessWidget {
  const _CategoryMenu({required this.category});

  final StudyCategorySummary category;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (value) async {
        if (value == 'rename') {
          final name = await _StudySpaceView._showCategoryNameDialog(context);
          if (context.mounted && name != null) {
            context.read<StudySpaceBloc>().add(
              RenameStudyCategoryRequested(category.id, name),
            );
          }
        } else if (value == 'delete') {
          final confirmed = await _confirmDeleteCategory(
            context,
            category.name,
          );
          if (context.mounted && confirmed) {
            context.read<StudySpaceBloc>().add(
              DeleteStudyCategoryRequested(category.id),
            );
          }
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(value: 'rename', child: Text('study_space.rename'.tr())),
        PopupMenuItem(
          value: 'delete',
          child: Text('study_space.delete_category'.tr()),
        ),
      ],
    );
  }
}

class _CategoryDetailsScreen extends StatefulWidget {
  const _CategoryDetailsScreen({required this.category});

  final StudyCategorySummary category;

  @override
  State<_CategoryDetailsScreen> createState() => _CategoryDetailsScreenState();
}

class _CategoryDetailsScreenState extends State<_CategoryDetailsScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<StudySpaceBloc>().add(
          StudyCategorySelected(widget.category.id),
        );
      }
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
      appBar: AppBar(title: Text(widget.category.name)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) =>
                  context.read<StudySpaceBloc>().add(StudySearchChanged(value)),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'study_space.search_hint'.tr(),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          context.read<StudySpaceBloc>().add(
                            StudySearchChanged(''),
                          );
                          setState(() {});
                        },
                        icon: const Icon(Icons.clear),
                      ),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<StudySpaceBloc, StudySpaceState>(
              builder: (context, state) {
                if (state.files.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        state.query.isEmpty
                            ? 'study_space.empty_category'.tr()
                            : 'study_space.no_results'.tr(),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                  itemCount: state.files.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) => _StudyFileTile(
                    file: state.files[index],
                    categoryId: widget.category.id,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StudyFileTile extends StatelessWidget {
  const _StudyFileTile({required this.file, required this.categoryId});

  final StudyFileRecord file;
  final int categoryId;

  Future<void> _openFile(BuildContext context) async {
    try {
      if (file.isPdf) {
        await Navigator.of(context).pushNamed(
          '/course-pdf-viewer',
          arguments: CoursePdfViewerParam.studyFile(fileId: file.id),
        );
        return;
      }
      await context.read<StudySpaceBloc>().repository.openFile(file);
    } on StudySpaceException catch (error) {
      if (context.mounted) {
        _StudySpaceView._showMessage(context, error.messageKey, isError: true);
      }
    } on Object {
      if (context.mounted) {
        _StudySpaceView._showMessage(
          context,
          'study_space.open_failed',
          isError: true,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: _FilePreview(file: file),
        title: Text(
          file.originalName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${_formatBytes(file.sizeBytes)} • ${_formatDate(file.updatedAt)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        onTap: () => _openFile(context),
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            if (value == 'open') {
              _openFile(context);
            } else if (value == 'move') {
              final target = await _showMoveDialog(context, categoryId);
              if (context.mounted && target != null) {
                context.read<StudySpaceBloc>().add(
                  MoveStudyFileRequested(file.id, target),
                );
              }
            } else if (value == 'delete') {
              final confirmed = await _confirmDeleteFile(
                context,
                file.originalName,
              );
              if (context.mounted && confirmed) {
                context.read<StudySpaceBloc>().add(
                  DeleteStudyFileRequested(file.id),
                );
              }
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: 'open', child: Text('study_space.open'.tr())),
            PopupMenuItem(value: 'move', child: Text('study_space.move'.tr())),
            PopupMenuItem(
              value: 'delete',
              child: Text('study_space.delete_file'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilePreview extends StatelessWidget {
  const _FilePreview({required this.file});

  final StudyFileRecord file;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    if (!file.isImage) {
      return CircleAvatar(
        backgroundColor: colors.primaryContainer.withValues(alpha: .18),
        foregroundColor: colors.primary,
        child: Icon(_iconForExtension(file.extension)),
      );
    }
    final repository = context.read<StudySpaceBloc>().repository;
    return FutureBuilder<String>(
      future: repository.resolveFilePath(file),
      builder: (context, snapshot) {
        final path = snapshot.data;
        if (path == null) {
          return CircleAvatar(
            backgroundColor: colors.primaryContainer.withValues(alpha: .18),
            foregroundColor: colors.primary,
            child: const Icon(Icons.image_outlined),
          );
        }
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            File(path),
            width: 48,
            height: 48,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => CircleAvatar(
              backgroundColor: colors.primaryContainer.withValues(alpha: .18),
              foregroundColor: colors.primary,
              child: const Icon(Icons.broken_image_outlined),
            ),
          ),
        );
      },
    );
  }
}

class _EmptyStudySpace extends StatelessWidget {
  const _EmptyStudySpace();

  @override
  Widget build(BuildContext context) {
    return _CenteredStudyMessage(
      icon: Icons.folder_open_outlined,
      title: 'study_space.empty_title'.tr(),
      body: 'study_space.empty_body'.tr(),
      actions: [
        FilledButton.icon(
          onPressed: () => _StudySpaceView._showAddMenu(context),
          icon: const Icon(Icons.add),
          label: Text('study_space.add_content'.tr()),
        ),
      ],
    );
  }
}

class _OwnerUnavailable extends StatelessWidget {
  const _OwnerUnavailable();

  @override
  Widget build(BuildContext context) {
    return _CenteredStudyMessage(
      icon: Icons.lock_outline,
      title: 'study_space.owner_unavailable'.tr(),
      body: 'study_space.login_to_view'.tr(),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _CenteredStudyMessage(
      icon: Icons.error_outline,
      title: 'study_space.generic_error'.tr(),
      body: 'study_space.try_again'.tr(),
      actions: [
        OutlinedButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: Text('study_space.retry'.tr()),
        ),
      ],
    );
  }
}

class _CenteredStudyMessage extends StatelessWidget {
  const _CenteredStudyMessage({
    required this.icon,
    required this.title,
    required this.body,
    this.actions = const [],
  });

  final IconData icon;
  final String title;
  final String body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: colors.primary),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
            ),
            if (actions.isNotEmpty) ...[
              const SizedBox(height: 20),
              Wrap(spacing: 8, runSpacing: 8, children: actions),
            ],
          ],
        ),
      ),
    );
  }
}

Future<bool> _confirmDeleteCategory(BuildContext context, String name) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('study_space.delete_category'.tr()),
      content: Text('study_space.delete_category_confirm'.tr(args: [name])),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text('study_space.cancel'.tr()),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text('study_space.delete'.tr()),
        ),
      ],
    ),
  );
  await _StudySpaceView._waitForModalExit();
  return result ?? false;
}

Future<bool> _confirmDeleteFile(BuildContext context, String name) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('study_space.delete_file'.tr()),
      content: Text('study_space.delete_file_confirm'.tr(args: [name])),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text('study_space.cancel'.tr()),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text('study_space.delete'.tr()),
        ),
      ],
    ),
  );
  await _StudySpaceView._waitForModalExit();
  return result ?? false;
}

Future<int?> _showMoveDialog(
  BuildContext context,
  int currentCategoryId,
) async {
  final categories = context
      .read<StudySpaceBloc>()
      .state
      .categories
      .where((category) => category.id != currentCategoryId)
      .toList();
  final result = await showDialog<int>(
    context: context,
    builder: (context) => SimpleDialog(
      title: Text('study_space.move_to'.tr()),
      children: [
        for (final category in categories)
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, category.id),
            child: Text(category.name),
          ),
      ],
    ),
  );
  await _StudySpaceView._waitForModalExit();
  return result;
}

String _formatDate(DateTime date) => DateFormat('yyyy/MM/dd').format(date);

String _formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  if (bytes < 1024 * 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
}

IconData _iconForExtension(String? extension) {
  switch (extension?.toLowerCase()) {
    case 'pdf':
      return Icons.picture_as_pdf_outlined;
    case 'doc':
    case 'docx':
      return Icons.article_outlined;
    case 'xls':
    case 'xlsx':
    case 'csv':
      return Icons.table_chart_outlined;
    case 'zip':
    case 'rar':
    case '7z':
      return Icons.archive_outlined;
    case 'mp3':
    case 'wav':
      return Icons.audio_file_outlined;
    case 'mp4':
    case 'mov':
      return Icons.video_file_outlined;
    default:
      return Icons.insert_drive_file_outlined;
  }
}
