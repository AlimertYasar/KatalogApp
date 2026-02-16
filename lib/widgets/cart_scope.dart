import 'package:flutter/material.dart';
import '../data/cart_model.dart';

class CartScope extends InheritedNotifier<ValueNotifier<CartModel>> {
  CartScope({super.key, required Widget child})
      : super(
          notifier: ValueNotifier<CartModel>(CartModel()),
          child: child,
        );

  static ValueNotifier<CartModel> of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope not found in widget tree');
    return scope!.notifier!;
  }
}
