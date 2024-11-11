import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/widgets/custom_tab_bar/tap_bar_item_widget.dart';

class CustomTapBarWidget extends StatelessWidget {
  final GenericBloc tabsBloc;

  const CustomTapBarWidget({super.key, required this.tabsBloc});

  @override
  Widget build(BuildContext context) {
    var state = tabsBloc.state.data;
    return Container(
      width: MediaQuery.of(context).size.width * 0.43,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: Dimens.borderRadius30PX,
      ),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => tabsBloc.onUpdateData(state == 0 ? 1 : 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          // mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TapBarItemWidget(
              index: 0,
              current: state,
              title: "تمويل",
            ),
            TapBarItemWidget(
              index: 1,
              current: state,
              title: "استثمار",
            )
          ],
        ),
      ),
    );
  }
}
