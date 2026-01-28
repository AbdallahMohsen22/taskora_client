import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/widgets/default_dialog.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_cubit.dart';
import 'package:taskora/features/ads/presentation/views/ads_view.dart';
import 'package:taskora/features/auctions/presentation/cubits/auctions_cubit.dart';
import 'package:taskora/features/auctions/presentation/views/auctions_view.dart';
import 'package:taskora/features/main/home/presentation/views/home_view.dart';
import 'package:taskora/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora/features/main/orders/presentation/views/orders_view.dart';
import 'package:taskora/features/main/settings/presentation/views/settings_view.dart';
import 'package:taskora/generated/assets.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // If settings tab is selected, refresh user data
    if (index == 3) {
      // Settings tab index is 3
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          try {
            context.read<UserCubit>().loadUser();
          } catch (e) {
            // Silently handle errors
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (shouldClose, value) async {
        shouldClose =
            await showDialog<bool>(
              context: context,
              builder: (context) => DefaultAlertDialog(
                title: context.tr.areYouSureYouWantToCloseTheApp,
                btn1: context.tr.common_yes,
                btn2: context.tr.common_no,
                onPressed1: () {
                  context.pop(true);
                  SystemNavigator.pop();
                },
                onPressed2: () => context.pop(false),
              ),
            ) ??
            false;
      },
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => di<OrdersCubit>()..loadOrders()),
          BlocProvider(
            create: (context) =>
                di<AdvertisementsCubit>()..loadAdvertisements(),
          ),
          BlocProvider(
            create: (context) => di<AuctionsCubit>()..loadAuctions(),
          ),
          BlocProvider(create: (context) => di<UserCubit>()),
        ],
        child: Scaffold(
          body: Center(
            child: IndexedStack(
              index: _selectedIndex,
              children: const [
                HomeView(),
                OrdersView(),
                AuctionsView(),
                AdsView(),
                SettingsView(),
              ],
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            items: [
              BottomNavigationBarItem(
                icon: SvgPicture.asset(Assets.svgsInactiveHome),
                activeIcon: SvgPicture.asset(Assets.svgsActiveHome),
                label: context.tr.home,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(Assets.svgsInactiveRequests),
                activeIcon: SvgPicture.asset(Assets.svgsActiveRequests),
                label: context.tr.requests,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  Assets.svgsAuctionIcon,
                  color: Colors.grey,
                ),
                activeIcon: SvgPicture.asset(
                  Assets.svgsAuctionIcon,
                  color: AppColors.primary,
                ),
                label: context.tr.auctions,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(Assets.svgsAdIcon, color: Colors.grey),
                activeIcon: SvgPicture.asset(
                  Assets.svgsAdIcon,
                  color: AppColors.primary,
                ),
                label: context.tr.advertisements,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(Assets.svgsInactiveSettings),
                activeIcon: SvgPicture.asset(Assets.svgsActiveSettings),
                label: context.tr.settings,
              ),
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
          ),
        ),
      ),
    );
  }
}
