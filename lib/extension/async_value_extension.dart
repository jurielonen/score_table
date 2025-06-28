import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'
    show AsyncValue, AsyncValueX;

import '../widget/custom_error_view.dart';
import '../widget/shimmer.dart';

extension AsyncValueExtension<T> on AsyncValue<T> {
  Widget whenForListTile({
    required Widget Function(T data) data,
    VoidCallback? onRetry,
    Widget Function()? loading,
  }) {
    return when(
      data: data,
      error: (error, _) => CustomErrorView(
        onRetry: onRetry,
        isRefreshing: isRefreshing,
      ),
      loading: () => ShimmerListTile(),
    );
  }

  Widget whenForSliverListView({
    required Widget Function(T data) data,
    VoidCallback? onRetry,
    Widget Function()? loading,
  }) {
    return when(
      data: data,
      error: (error, _) {
        return SliverToBoxAdapter(
          child: CustomErrorView(
            onRetry: onRetry,
            isRefreshing: isRefreshing,
          ),
        );
      },
      loading: () => SliverToBoxAdapter(child: ShimmerListView()),
    );
  }
}
