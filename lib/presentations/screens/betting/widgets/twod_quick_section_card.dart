import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:flutter/material.dart';
import 'twod_grid_item.dart';

class TwodQuickSectionCard extends StatelessWidget {
  final String title;
  final List<String> items;
  final List<String> selectedItems; 
  final Function(String) onSelected;

  const TwodQuickSectionCard({
    super.key,
    required this.title,
    required this.items,
    required this.selectedItems,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary.withValues(alpha: .2)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            text: title,
            backgroundColor: AppColors.hightlight,
            onPressed: () {},
            borderRadius: 8,
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 1.5,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              final isSelected = selectedItems.contains(item);

              return TwodGridItem(
                text: item,
                isSelected: isSelected,
                onTap: () => onSelected(item),
              );
            },
          ),
        ],
      ),
    );
  }
}