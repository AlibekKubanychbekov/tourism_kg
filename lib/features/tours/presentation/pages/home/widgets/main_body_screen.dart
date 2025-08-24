import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/base/base_event.dart';
import 'package:tourism_kg/core/base/base_state.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/enum/state_enum.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/core/widgets/main_image_banner.dart';
import 'package:tourism_kg/core/widgets/tours_card_widget.dart';
import 'package:tourism_kg/core/widgets/tours_switch_button.dart';
import 'package:tourism_kg/features/tours/domain/entities/tour_entity.dart';
import 'package:tourism_kg/features/tours/presentation/pages/home/bloc/main_bloc.dart';
import 'package:tourism_kg/features/tours/presentation/pages/view/tour_details_screen.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => di<MainBloc>()..add(GetData(NoParams())),
        child: const MainView(),
      ),
    );
  }
}

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          automaticallyImplyLeading: false,
          pinned: true,
          floating: true,
          snap: true,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          flexibleSpace: const FlexibleSpaceBar(
            background: Stack(children: [MainImageBanner()]),
          ),
          expandedHeight: context.heightScr * 0.27,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50),
            child: Padding(
              padding: EdgeInsets.only(
                top: context.heightScr * 0.01,
                left: context.widthScr * 0.095,
                right: context.widthScr * 0.095,
              ),
              child: const ToursSwitchButton(),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(height: context.heightScr * 0.044 + 24),
        ),
        BlocBuilder<MainBloc, BaseState<List<TourEntity>>>(
          builder: (context, state) {
            switch (state.status) {
              case BaseStatus.loading:
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              case BaseStatus.success:
                final items = state.data ?? [];
                return SliverList.separated(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final model = items[index];
                    return ToursCardWidget(
                      tour: model,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) =>
                                TourDetailsScreen(subject: model),
                          ),
                        );
                      },
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 24),
                );
              case BaseStatus.failure:
                return SliverFillRemaining(
                  child: Center(
                    child: Text(state.message ?? 'Ошибка загрузки данных'),
                  ),
                );
              case BaseStatus.initial:
                return const SliverToBoxAdapter(child: SizedBox.shrink());
              case BaseStatus.deleted:
                throw UnimplementedError();
            }
          },
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 6)),
      ],
    );
  }
}
