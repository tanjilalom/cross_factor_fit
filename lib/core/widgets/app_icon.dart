import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Keeps existing IconData call sites while using the original design vectors.
class AppIcon extends StatelessWidget {
  const AppIcon(this.icon,
      {super.key, this.size, this.color, this.semanticLabel});
  final IconData? icon;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  String? get _asset {
    if ([Icons.add, Icons.add_rounded].contains(icon)) return 'plus';
    if ([Icons.remove, Icons.remove_rounded].contains(icon)) return 'minus';
    if ([Icons.check, Icons.check_rounded].contains(icon)) return 'check';
    if ([Icons.chevron_left, Icons.arrow_back_ios_new_rounded].contains(icon)) {
      return 'chevron_left';
    }
    if ([Icons.chevron_right, Icons.chevron_right_rounded].contains(icon)) {
      return 'chevron_right';
    }
    if ([Icons.close, Icons.close_rounded].contains(icon)) return 'close';
    if ([Icons.workspace_premium_outlined].contains(icon)) return 'crown';
    if ([Icons.local_fire_department_outlined].contains(icon)) return 'flame';
    if ([Icons.notifications_none_rounded, Icons.notifications_outlined]
        .contains(icon)) {
      return 'bell';
    }
    if ([Icons.language, Icons.language_rounded].contains(icon)) return 'globe';
    if ([
      Icons.fitness_center,
      Icons.fitness_center_rounded,
      Icons.fitness_center_outlined
    ].contains(icon)) {
      return 'dumbbell';
    }
    if ([Icons.water_drop_outlined].contains(icon)) return 'droplet';
    if ([Icons.nightlight_outlined, Icons.bedtime_outlined].contains(icon)) {
      return 'moon';
    }
    if ([Icons.home_outlined].contains(icon)) return 'home';
    if ([Icons.restaurant_outlined, Icons.restaurant_menu_rounded]
        .contains(icon)) {
      return 'fuel';
    }
    if ([Icons.self_improvement_rounded].contains(icon)) return 'recover';
    if ([Icons.person_outline_rounded].contains(icon)) return 'profile';
    if ([Icons.menu_book_outlined, Icons.menu_book_rounded].contains(icon)) {
      return 'book';
    }
    if ([Icons.lock_outline, Icons.lock_outline_rounded].contains(icon)) {
      return 'lock';
    }
    if ([Icons.mic_none_rounded, Icons.mic_none_outlined, Icons.mic]
        .contains(icon)) {
      return 'mic';
    }
    if ([Icons.emoji_events_outlined, Icons.emoji_events_rounded]
        .contains(icon)) {
      return 'trophy';
    }
    if ([Icons.edit_outlined].contains(icon)) return 'pen';
    if ([Icons.wb_sunny_outlined].contains(icon)) return 'sun';
    if ([Icons.air_rounded, Icons.air].contains(icon)) return 'wind';
    if ([Icons.favorite_border_rounded, Icons.monitor_heart_outlined]
        .contains(icon)) {
      return 'heart';
    }
    if ([Icons.graphic_eq_rounded].contains(icon)) return 'audio_lines';
    if ([Icons.play_arrow_outlined, Icons.play_arrow_rounded, Icons.play_arrow]
        .contains(icon)) {
      return 'play';
    }
    if ([Icons.pause_rounded, Icons.pause].contains(icon)) return 'pause';
    if ([Icons.skip_previous_outlined].contains(icon)) return 'skip_back';
    if ([Icons.skip_next_outlined].contains(icon)) return 'skip_forward';
    if ([Icons.balance_rounded, Icons.monitor_weight_outlined].contains(icon)) {
      return 'scale';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final asset = _asset;
    if (asset == null) {
      return Icon(icon, size: size, color: color, semanticLabel: semanticLabel);
    }
    final side = size ?? IconTheme.of(context).size ?? 24;
    final tint = color ?? IconTheme.of(context).color;
    return Semantics(
        label: semanticLabel,
        child: SizedBox(
            width: side,
            height: side,
            child: FittedBox(
                child: SvgPicture.asset('assets/icons/figma_$asset.svg',
                    colorFilter: tint == null
                        ? null
                        : ColorFilter.mode(tint, BlendMode.srcIn)))));
  }
}
