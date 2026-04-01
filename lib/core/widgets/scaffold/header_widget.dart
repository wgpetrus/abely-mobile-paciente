import 'package:abely/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Header transparente fixo da Home com avatar, saudação e ações.
class AbelyHeader extends StatelessWidget {
  final String userName;
  final String userLocation;
  final String? avatarUrl;
  final VoidCallback? onCalendarTap;
  final VoidCallback? onNotificationTap;
  final int? calendarBadgeCount;
  final int? notificationBadgeCount;

  const AbelyHeader({
    super.key,
    required this.userName,
    required this.userLocation,
    this.avatarUrl,
    this.onCalendarTap,
    this.onNotificationTap,
    this.calendarBadgeCount,
    this.notificationBadgeCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.transparent,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: _buildTopSection(),
        ),
      ),
    );
  }

  Widget _buildTopSection() {
    return Row(
      children: [
        _buildAvatar(),
        AbelySpacer.horizontalMedium(),
        Expanded(child: _buildUserInfo()),
        AbelySpacer.horizontalMedium(),
        _buildActions(),
      ],
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.neutralWhite,
          width: 2,
        ),
        image: avatarUrl != null
            ? DecorationImage(
                image: NetworkImage(avatarUrl!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: avatarUrl == null
          ? Icon(
              FluentIcons.person_24_filled,
              size: 30,
              color: AppColors.neutralWhite.withOpacity(0.7),
            )
          : null,
    );
  }

  Widget _buildUserInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Olá 👋 $userName',
          style: Get.textTheme.titleMedium?.copyWith(
            color: AppColors.neutralWhite,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        AbelySpacer.small(),
        Row(
          children: [
            Icon(
              FluentIcons.location_24_filled,
              size: 16,
              color: AppColors.neutralWhite,
            ),
            AbelySpacer.horizontalSmall(),
            Flexible(
              child: Text(
                userLocation,
                style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralWhite,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActions() {
    return Row(
      children: [
        _buildActionButton(
          icon: FluentIcons.calendar_24_regular,
          badgeCount: calendarBadgeCount,
          onTap: onCalendarTap,
        ),
        AbelySpacer.horizontalMedium(),
        _buildActionButton(
          icon: FluentIcons.alert_24_regular,
          badgeCount: notificationBadgeCount,
          onTap: onNotificationTap,
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    int? badgeCount,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.neutralWhite,
                width: 2,
              ),
            ),
            child: Icon(
              icon,
              size: 24,
              color: AppColors.neutralWhite,
            ),
          ),
          if (badgeCount != null && badgeCount > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(
                  minWidth: 18,
                  minHeight: 18,
                ),
                child: Text(
                  badgeCount > 9 ? '9+' : badgeCount.toString(),
                  style: Get.textTheme.bodySmall?.copyWith(
                    color: AppColors.neutralWhite,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
