import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/widgets/custom_tab_bar/custom_tap_bar_widget.dart';
import 'package:flutter_tdd/core/widgets/home_app_bar_widget.dart';
import 'package:flutter_tdd/features/home_investment/presentation/pages/home_investment_screen/home_investment_screen_imports.dart';
import 'package:flutter_tdd/features/home_loan/presentation/pages/home_loan_screen/home_loan_screen_imports.dart';

class CustomTapBarPages extends StatelessWidget {
  final GenericBloc<int> tabsBloc;
  final Widget firstTab;
  final Widget secondTab;

  const CustomTapBarPages({super.key, required this.tabsBloc, required this.firstTab, required this.secondTab});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc<int>, GenericState<int>>(
      bloc: tabsBloc,
      builder: (context, state) {
        return Column(
          children: [
            Gaps.vGap50,
            const HomeAppBarWidget(),
            Gaps.vGap5,
            CustomTapBarWidget(tabsBloc: tabsBloc),
            Gaps.vGap5,
            Expanded(
              child: state.data == 0 ? firstTab : secondTab,
            )
          ],
        );
      },
    );
  }
}
