import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';

import '../../../core/theme/app_colors.dart';
final quantityProvider = StateProvider.family<int, int>((ref, productId) {
  return 1;
});
class QuantitySelector extends HookConsumerWidget {
  final int productId;
  final int maxQuantity;
  final ValueChanged<int>? onChanged;

  const QuantitySelector({
    super.key,
    required this.productId,
    this.maxQuantity = 25,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quantity = ref.watch(quantityProvider(productId));
    final quantityNotifier = ref.read(quantityProvider(productId).notifier);

    void increment() {
      if (quantity < maxQuantity) {
        quantityNotifier.state++;
        onChanged?.call(quantityNotifier.state);
      }
    }

    void decrement() {
      if (quantity > 1) {
        quantityNotifier.state--;
        onChanged?.call(quantityNotifier.state);
      }
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.remove,color: AppColors.primary,),
          onPressed: decrement,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            quantity.toString(),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.add,color: AppColors.primary),
          onPressed: increment,
        ),
      ],
    );
  }
}