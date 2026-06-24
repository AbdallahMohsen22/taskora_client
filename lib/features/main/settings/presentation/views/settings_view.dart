import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/models/user_model.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/main/settings/data/models/setting_option_model.dart';
import 'package:taskora/features/main/settings/presentation/widgets/settings_item.dart';
import 'package:taskora/generated/assets.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView>
    with AutomaticKeepAliveClientMixin, WidgetsBindingObserver {
  bool _wasVisible = false;
  DateTime? _lastLoadTime;
  static const Duration _minRefreshInterval = Duration(seconds: 2);

  @override
  bool get wantKeepAlive => true;

  void _loadUserDataIfNeeded() {
    final now = DateTime.now();
    // Avoid excessive calls - only refresh if more than 2 seconds have passed
    if (_lastLoadTime == null ||
        now.difference(_lastLoadTime!) > _minRefreshInterval) {
      _lastLoadTime = now;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<UserCubit>().loadUser();
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Reload user data when view is first created
    _loadUserDataIfNeeded();
    _wasVisible = true;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    // Reload user data when app comes back to foreground
    if (state == AppLifecycleState.resumed && mounted && _wasVisible) {
      _loadUserDataIfNeeded();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reload user data every time dependencies change (e.g., navigating to this view)
    // This ensures we have the latest data when opening or navigating to settings
    _loadUserDataIfNeeded();
  }

  @override
  void didUpdateWidget(SettingsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reload user data when widget is updated (e.g., tab becomes visible in IndexedStack)
    // This is important for IndexedStack where widget stays alive but visibility changes
    _loadUserDataIfNeeded();
  }

  String _getFullName(String? firstName, String? lastName) {
    final first = firstName?.trim() ?? '';
    final last = lastName?.trim() ?? '';
    if (first.isEmpty && last.isEmpty) {
      return 'User';
    }
    return '$first $last'.trim();
  }

  String _getRoleDisplay(String? role) {
    if (role == null || role.isEmpty) {
      return '';
    }
    // You can add translation logic here if needed
    // For now, returning the role as-is or formatted
    return role;
  }

  Widget _buildStateWidget(UserState state, BuildContext context) {
    return state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => const Center(child: CircularProgressIndicator()),
      loaded: (user) => _buildUserInfo(user, context),
      error: (message) => Column(
        children: [
          Icon(
            Icons.error_outline,
            size: 48.w,
            color: AppColors.grey.shade400,
          ),
          hGap10,
          Text(
            message,
            style: CustomTextStyle.kTextStyleF16.copyWith(
              color: AppColors.grey.shade600,
            ),
          ),
          hGap10,
          ElevatedButton(
            onPressed: () {
              context.read<UserCubit>().loadUser();
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfo(UserModel user, BuildContext context) {
    final fullName = _getFullName(
      user.firstName,
      user.lastName,
    );
    final role = _getRoleDisplay(user.role);
    final avatarUrl = user.avatar;

    return Column(
      children: [
        // Avatar
        if (avatarUrl != null && avatarUrl.isNotEmpty)
          ClipOval(
            child: CachedNetworkImage(
              imageUrl: '${ApiConstants.imageUrl}$avatarUrl',
              width: 80.w,
              height: 80.w,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  color: AppColors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  color: AppColors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person,
                  size: 40.w,
                  color: AppColors.grey.shade400,
                ),
              ),
            ),
          )
        else
          Container(
            width: 80.w,
            height: 80.w,
            decoration: BoxDecoration(
              color: AppColors.grey.shade200,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person,
              size: 40.w,
              color: AppColors.grey.shade400,
            ),
          ),
        if (avatarUrl != null && avatarUrl.isNotEmpty) hGap15,
        // Name
        Text(
          fullName,
          style: CustomTextStyle.kTextStyleF20.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
          ),
        ),
        //SizedBox(height: 10.h),
        _buildQuickActions(context, role),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context, String role) {
    return Padding(
      padding: EdgeInsets.only(top: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildQuickActionIcon(
            icon: SvgPicture.asset(
              Assets.svgsMessage,
              width: 30.w,
              height: 30.w,
              colorFilter: const ColorFilter.mode(
                AppColors.primaryBlue,
                BlendMode.srcIn,
              ),
            ),
            onTap: () => context.pushNamed(Routes.myChats),
          ),

          _buildQuickActionIcon(
            icon: SvgPicture.asset(
              Assets.svgsInactiveHeart,
              width: 30.w,
              height: 30.w,
              colorFilter: const ColorFilter.mode(
                AppColors.primaryBlue,
                BlendMode.srcIn,
              ),
            ),
            onTap: () => context.pushNamed(Routes.favorites),
          ),

          _buildQuickActionIcon(
            icon: SvgPicture.asset(
              Assets.svgsInactiveOffers,
              width: 30.w,
              height: 30.w,
              colorFilter: const ColorFilter.mode(
                AppColors.primaryBlue,
                BlendMode.srcIn,
              ),
            ),
            onTap: () => context.pushNamed(Routes.offersView),
          ),

          _buildQuickActionIcon(
            icon: Icon(
              Icons.support_agent_rounded,
              color: AppColors.primaryBlue,
              size: 32.w,
            ),
            onTap: () => context.pushNamed(Routes.technicalSupport),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionIcon({
    required Widget icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.all(8.r),
        child: icon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    final options = getSettingsOptions(context);
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<UserCubit, UserState>(
          builder: (context, state) {
            return CustomScrollView(
              slivers: [
                CustomSliverAppBar(
                  locationFuture: LocationProvider.getLocation(),
                  currentTab: Tabs.settings,
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        hGap20,
                        _buildStateWidget(state, context),
                        hGap35,
                        ...options.map(
                          (e) => SettingsItem(
                            title: e.title,
                            onTap: e.onTap,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
