import  'package:flutter/material.dart';

import  '../../../core/design_system/app_color_scheme.dart';
import  '../../../core/utils/size_utils.dart';


class ViewToggleButtons extends StatelessWidget {
  final bool isGridView;
  final VoidCallback onToggle;

  const ViewToggleButtons({
    super.key,
    required this.isGridView,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToggleButton(
            context: context,
            icon: Icons.grid_view,
            isSelected: isGridView,
            onTap: () {
              if (!isGridView) onToggle();
            },
          ),
          Container(
            width: 1,
            height: 32,
            color: Theme.of(context).dividerColor,
          ),
          _buildToggleButton(
            context: context,
            icon: Icons.list,
            isSelected: !isGridView,
            onTap: () {
              if (isGridView) onToggle();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton({
    required BuildContext context,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      child: Container(
        padding: const EdgeInsets.all(AppConstants.smallPadding),
        decoration: BoxDecoration(
          color: isSelected 
              ? AppColors.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
        child: Icon(
          icon,
          size: 20,
          color: isSelected 
              ? AppColors.primary
              : Theme.of(context).iconTheme.color,
        ),
      ),
    );
  }
}
