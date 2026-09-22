import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../courses/view/course_details_screen.dart';
import 'manager/bloc/home_bloc.dart';
import 'widgets/notification_card.dart';

@AutoRoutePage(path: '/notifications')
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final HomeBloc _homeBloc;

  @override
  void initState() {
    super.initState();
    _homeBloc = getIt<HomeBloc>()..add(LoadNotificationsEvent());
  }

  @override
  void dispose() {
    _homeBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider.value(
      value: _homeBloc,
      child: BlocConsumer<HomeBloc, HomeState>(
        listenWhen: (p, c) =>
            p.notificationsStatus != c.notificationsStatus &&
            c.notificationsStatus == BlocStatus.failed,
        listener: (context, state) {
          AppToast.showToast(
            context: context,
            message: state.errorMessage ?? 'profile.load_failed'.tr(),
            type: ToastificationType.error,
          );
        },
        builder: (context, state) {
          final items = state.notifications;

          return Scaffold(
            backgroundColor: colors.brandDark,
            appBar: AppBar(
              backgroundColor: colors.surfaceContainerLow.withValues(
                alpha: 0.9,
              ),
              leading: IconButton(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: Icon(Icons.arrow_back, color: colors.onSurface),
              ),
              title: Text(
                'home.notifications_title'.tr(),
                style: textTheme.headlineMedium?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: false,
              actions: [
                TextButton(
                  onPressed: () =>
                      _homeBloc.add(MarkAllNotificationsReadEvent()),
                  child: Text(
                    'home.notifications_mark_all_read'.tr(),
                    style: textTheme.labelLarge?.copyWith(
                      color: colors.primary,
                    ),
                  ),
                ),
              ],
            ),
            body: AppMotionSwitcher(
              child:
                  state.notificationsStatus == BlocStatus.loading &&
                      items.isEmpty
                  ? const Center(
                      key: ValueKey('notifications-loading'),
                      child: CircularProgressIndicator(),
                    )
                  : RefreshIndicator(
                      key: const ValueKey('notifications-content'),
                      onRefresh: () async {
                        _homeBloc.add(LoadNotificationsEvent());
                        await Future<void>.delayed(
                          const Duration(milliseconds: 300),
                        );
                      },
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(
                          AppTheme.screenMargin,
                          AppTheme.gutter,
                          AppTheme.screenMargin,
                          48,
                        ),
                        itemCount: items.length,
                        separatorBuilder: (_, index) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return NotificationCard(
                            key: ValueKey(item.id),
                            item: item,
                            onTap: () {
                              if (!item.isRead) {
                                _homeBloc.add(
                                  MarkNotificationReadEvent(id: item.id),
                                );
                              }
                              if (item.actionType == 'course' &&
                                  item.actionId != null) {
                                context.pushRoute(
                                  '/course-details',
                                  arguments: CourseDetailsScreenParam(
                                    courseId: '${item.actionId}',
                                    isSubscribed: true,
                                  ),
                                );
                              }
                            },
                          );
                        },
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
