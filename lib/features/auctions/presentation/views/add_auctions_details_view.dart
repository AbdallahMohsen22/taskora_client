import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_form_data_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/create_auction_cubit.dart';
import 'package:taskora/features/auctions/presentation/widgets/add_auctions_details_form.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_number.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_purpose.dart';
import 'package:taskora/features/listings/presentation/widgets/second_add_step_header.dart';

class AddAuctionsDetailsView extends StatefulWidget {
  const AddAuctionsDetailsView({super.key});

  @override
  State<AddAuctionsDetailsView> createState() => _AddAuctionsDetailsViewState();
}

class _AddAuctionsDetailsViewState extends State<AddAuctionsDetailsView> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CreateAuctionCubit>(
          create: (context) => di<CreateAuctionCubit>(),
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.p16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SecondAddStepHeader(
                        listingType: ListingType.auction,
                      ),
                      hGap25,
                      const ListingTypeNumber(
                        listingType: ListingType.auction,
                      ),
                      hGap10,
                      const ListingTypePurpose(
                        listingType: ListingType.auction,
                      ),
                      hGap20,
                      const AddAuctionsDetailsForm(),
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
