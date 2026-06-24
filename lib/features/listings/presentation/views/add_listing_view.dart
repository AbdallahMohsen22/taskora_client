import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisement_form_data_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/create_advertisement_cubit.dart';
import 'package:taskora/features/ads/presentation/widgets/add_advertisement_form.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_form_data_cubit.dart';
import 'package:taskora/features/auctions/presentation/widgets/add_auctions_form.dart';
import 'package:taskora/features/listings/presentation/widgets/add_listing_header.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart';

class AddListingView extends StatefulWidget {
  const AddListingView({super.key});

  @override
  State<AddListingView> createState() => _AddListingViewState();
}

class _AddListingViewState extends State<AddListingView> {
  late ListingType listingType;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    listingType = args is ListingType ? args : ListingType.advertisement;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CreateAdvertisementCubit>(
          create: (context) => di<CreateAdvertisementCubit>(),
        ),
        BlocProvider<CategoriesCubit>(
          create: (context) => di<CategoriesCubit>(),
        ),
        BlocProvider<AdvertisementFormDataCubit>.value(
          value: di<AdvertisementFormDataCubit>(),
        ),
        BlocProvider<AuctionFormDataCubit>.value(
          value: di<AuctionFormDataCubit>(),
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              CustomSliverAppBar(
                locationFuture: LocationProvider.getLocation(),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AddListingHeader(listingType: listingType),
                      hGap25,
                      if (listingType == ListingType.advertisement)
                        const AddAdvertisementForm()
                      else
                        const AddAuctionsForm(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
