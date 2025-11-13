import 'package:flutter/material.dart';
import '../models/category.dart';

/// Chip widget for displaying and selecting categories
class CategoryChip extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final bool isEnabled;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final bool showDeleteButton;
  final double? budgetAmount;
  final double? spentAmount;

  const CategoryChip({
    super.key,
    required this.category,
    this.isSelected = false,
    this.isEnabled = true,
    this.onTap,
    this.onDelete,
    this.showDeleteButton = false,
    this.budgetAmount,
    this.spentAmount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isOverBudget = budgetAmount != null && 
                        spentAmount != null && 
                        spentAmount! > budgetAmount!;

    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected 
              ? category.color.withOpacity(0.2)
              : category.color.withOpacity(0.1),
          border: Border.all(
            color: isSelected 
                ? category.color
                : category.color.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Category icon
            Icon(
              category.icon,
              size: 16,
              color: isEnabled ? category.color : category.color.withOpacity(0.5),
            ),
            const SizedBox(width: 6),
            // Category name
            Text(
              category.name,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isEnabled 
                    ? (isSelected ? category.color : theme.colorScheme.onSurface)
                    : theme.colorScheme.onSurface.withOpacity(0.5),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            // Budget indicator
            if (budgetAmount != null && spentAmount != null) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isOverBudget 
                      ? theme.colorScheme.error.withOpacity(0.1)
                      : theme.colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${(spentAmount! / budgetAmount! * 100).toInt()}%',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isOverBudget 
                        ? theme.colorScheme.error
                        : theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            // Delete button
            if (showDeleteButton && onDelete != null) ...[
              const SizedBox(width: 4),
              GestureDetector(
                onTap: onDelete,
                child: Icon(
                  Icons.close,
                  size: 16,
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Grid of category chips for selection
class CategoryChipGrid extends StatelessWidget {
  final List<Category> categories;
  final String? selectedCategoryId;
  final Function(Category)? onCategorySelected;
  final bool showBudgetInfo;
  final Map<String, double>? categorySpentAmounts;
  final Map<String, double>? categoryBudgetAmounts;

  const CategoryChipGrid({
    super.key,
    required this.categories,
    this.selectedCategoryId,
    this.onCategorySelected,
    this.showBudgetInfo = false,
    this.categorySpentAmounts,
    this.categoryBudgetAmounts,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: categories.map((category) {
        final isSelected = selectedCategoryId == category.id;
        final spentAmount = categorySpentAmounts?[category.id] ?? 0.0;
        final budgetAmount = categoryBudgetAmounts?[category.id] ?? category.budgetLimit;

        return CategoryChip(
          category: category,
          isSelected: isSelected,
          onTap: () => onCategorySelected?.call(category),
          budgetAmount: budgetAmount,
          spentAmount: spentAmount,
        );
      }).toList(),
    );
  }
}

/// Category chip with budget progress bar
class CategoryChipWithProgress extends StatelessWidget {
  final Category category;
  final double spentAmount;
  final double? budgetAmount;
  final bool isSelected;
  final VoidCallback? onTap;

  const CategoryChipWithProgress({
    super.key,
    required this.category,
    required this.spentAmount,
    this.budgetAmount,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = budgetAmount != null && budgetAmount! > 0 
        ? (spentAmount / budgetAmount!).clamp(0.0, 1.0)
        : 0.0;
    final isOverBudget = progress > 1.0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected 
              ? category.color.withOpacity(0.2)
              : theme.colorScheme.surface,
          border: Border.all(
            color: isSelected 
                ? category.color
                : theme.colorScheme.outline.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category header
            Row(
              children: [
                Icon(
                  category.icon,
                  color: category.color,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    category.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '\$${spentAmount.toStringAsFixed(2)}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isOverBudget ? theme.colorScheme.error : null,
                  ),
                ),
              ],
            ),
            
            // Budget info
            if (budgetAmount != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    'Budget: \$${budgetAmount!.toStringAsFixed(2)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isOverBudget ? theme.colorScheme.error : null,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              
              // Progress bar
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: theme.colorScheme.outline.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation<Color>(
                  isOverBudget ? theme.colorScheme.error : category.color,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
