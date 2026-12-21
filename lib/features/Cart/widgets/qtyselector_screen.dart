import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/app_colors.dart';

class QtySelectorScreen extends HookConsumerWidget {
  final int productId;
  final int initialQty;
  final ValueChanged<int>? onChanged;

  const QtySelectorScreen({
    super.key,
    required this.productId,
    this.initialQty = 1,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final qty = useState(initialQty);
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.remove,color: AppColors.black),
          onPressed: () {
            if (qty.value > 1) {
              qty.value--;
              onChanged?.call(qty.value);
            }
          },
        ),
        Container(
          width: 30,
          height: 40,
          decoration: BoxDecoration(
              border: Border.all(
                color: Colors.grey, // border color
                width: 2,            // border width
              ),
              borderRadius: BorderRadius.circular(4)
          ),
          child: Center(
            child: Text(
                qty.value.toString()),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.add,color: AppColors.black),
          onPressed: () {
            qty.value++;
            onChanged?.call(qty.value);
          },
        ),
      ],
    );
  }
}
