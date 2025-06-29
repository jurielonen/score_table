import 'package:flutter/material.dart';

class PressableContainer extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final List<BoxShadow>? boxShadow;
  final BoxBorder? border;
  final BoxConstraints? constraints;

  static const defaultBoxShadow = [
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.25),
      spreadRadius: 0,
      blurRadius: 4,
      offset: Offset(0, 4),
    ),
  ];

  static const defaultBorderRadius = BorderRadius.all(Radius.circular(16));

  const PressableContainer({
    super.key,
    required this.child,
    this.onTap,
    this.width,
    this.height,
    this.backgroundColor,
    this.margin,
    this.padding,
    this.borderRadius,
    this.boxShadow,
    this.border,
    this.constraints,
  });

  const PressableContainer.card({
    super.key,
    required this.child,
    this.onTap,
    this.width,
    this.height,
    this.backgroundColor,
    this.margin,
    this.padding,
    this.borderRadius = defaultBorderRadius,
    this.boxShadow = defaultBoxShadow,
    this.border,
    this.constraints,
  });

  @override
  Widget build(BuildContext context) => Semantics(
        container: true,
        button: onTap != null,
        child: Container(
          width: width,
          height: height,
          margin: margin,
          padding: padding,
          constraints: constraints,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: borderRadius,
            boxShadow: boxShadow,
            border: border,
          ),
          child: Material(
            color: Colors.transparent,
            clipBehavior: Clip.antiAlias,
            elevation: 0,
            borderRadius: borderRadius,
            child: InkWell(
              onTap: onTap,
              child: child,
            ),
          ),
        ),
      );
}
