import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/constants/app_colors.dart';

class SettingsPageSwitchListTile extends StatelessWidget {
  const SettingsPageSwitchListTile({
    super.key,
    required this.value,
    required this.title,
    required this.subTitle,
    required this.onChanged,
  });

  final bool value;
  final String title;
  final String subTitle;
  final void Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    // Own Material so ink/background are not hidden by the parent card DecoratedBox.
    return Material(
      color: Colors.transparent,
      child: SwitchListTile.adaptive(
        activeThumbColor: AppColors.primaryDark,
        activeTrackColor: AppColors.primaryLight,
        title: Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          subTitle,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
