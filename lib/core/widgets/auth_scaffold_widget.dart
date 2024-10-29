import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

import '../../res.dart';

class AuthScaffoldWidget extends StatelessWidget {
  final Widget child;
  final bool? showLoginBGHeader;
  const AuthScaffoldWidget({super.key, required this.child,  this.showLoginBGHeader=true});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
          backgroundColor: context.colors.background,
          body: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if(showLoginBGHeader==true)Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(Res.loginBGHeader, scale: 2),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  child: Image.asset(Res.loginBGFooter, scale: 2),
                ),

                child
              ],
            ),
          )),
    );
  }
}
