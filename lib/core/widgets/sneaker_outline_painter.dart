import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Original Figma jogging illustration, exported from node 2219:13211.
class SneakerBackgroundGraphic extends StatelessWidget {
  const SneakerBackgroundGraphic({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      top: MediaQuery.sizeOf(context).height / 2 + 71,
      child: IgnorePointer(
        child: SvgPicture.asset('assets/icons/jogging.svg'),
      ),
    );
  }
}
