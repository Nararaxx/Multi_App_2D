import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/utils/datetime_utils.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/notification_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  void _showMarkAllReadConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return ConfirmDialog(
          title: "mark_all_read".tr(),
          message: "noti_confirm_message".tr(),
          confirmText: "confirm".tr(),
          cancelText: "cancel".tr(),
          confirmColor: AppColors.primary,
          onConfirm: () {
            Navigator.pop(dialogContext);
            ref
                .read(notificationProvider.notifier)
                .markAllNotificationsAsRead();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;
    final notiState = ref.watch(notificationProvider);

    return Scaffold(
      appBar: MyAppbar(
        title: 'notis'.tr(),
        onBackPress: () => context.pop(),
        actions: [
          SizedBox(
            height: 32,
            child: AppButton(
              width: 130,
              text: "mark_all_read".tr(),
              onPressed: () {
                _showMarkAllReadConfirmDialog(context);
              },
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: notiState.when(
        data: (stateData) {
          final notis = stateData.notifications;
          if (notis.isEmpty) {
            return Center(
              child: EmptyStateWidget(
                icon: PhosphorIcons.bellSlash(),
                title: 'no_notifications'.tr(),
                description: 'no_notifications_desc'.tr(),
                action: AppButton(
                  width: 150,
                  text: "refresh".tr(),
                  onPressed: () => ref
                      .read(notificationProvider.notifier)
                      .refreshNotifications(),
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () =>
                ref.read(notificationProvider.notifier).refreshNotifications(),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: notis.length + (stateData.hasMore ? 1 : 0),
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (index == notis.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: stateData.isLoadingMore
                        ? const Center(
                            child: SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        : AppButton(
                            text: "load_more".tr(),
                            onPressed: () {
                              ref
                                  .read(notificationProvider.notifier)
                                  .fetchNextPage();
                            },
                          ),
                  );
                }

                final item = notis[index];
                return _buildNotificationItem(item, appTextTheme);
              },
            ),
          );
        },
        error: (error, stackTrace) => Center(
          child: EmptyStateWidget(
            icon: PhosphorIcons.bellSlash(),
            title: 'no_notifications'.tr(),
            description: 'no_notifications_desc'.tr(),
            action: AppButton(
              width: 150,
              text: "refresh".tr(),
              onPressed: () => ref
                  .read(notificationProvider.notifier)
                  .refreshNotifications(),
            ),
          ),
        ),
        loading: () => Skeletonizer(
          enabled: true,
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: 6,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return _buildNotificationItem(
                DummyNotificationItem(),
                appTextTheme,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem(dynamic item, TextTheme appTextTheme) {
    return GestureDetector(
      onTap: () {
        if (item is! DummyNotificationItem && !item.read) {
          ref
              .read(notificationProvider.notifier)
              .markNotificationAsRead(item.id);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: item.read
              ? AppColors.cardBg
              : AppColors.primary.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: item.read
                ? AppColors.primary.withValues(alpha: 0.2)
                : AppColors.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.2),
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                item.read
                    ? PhosphorIcons.bellSimple()
                    : PhosphorIcons.bellRinging(),
                color: item.read ? Colors.grey : AppColors.primary,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.title ?? 'No Title',
                          style: appTextTheme.headlineSmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "${DateTimeUtils.convertDateFormat(item.createdAt)} ${DateTimeUtils.formatTo12Hour(item.createdAt)}",
                        style: appTextTheme.labelSmall?.copyWith(
                          color: Colors.black.withValues(alpha: .5),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.content ?? 'Notification description goes here.',
                    style: TextStyle(
                      color: item.read ? Colors.grey.shade700 : Colors.black87,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DummyNotificationItem {
  final int id = 0;
  final String title = "Notification Title Loading";
  final String content =
      "This is dummy content to show skeleton loading layout perfectly.";
  final String createdAt = "2026-05-21T12:00:00Z";
  final bool read = true;
}