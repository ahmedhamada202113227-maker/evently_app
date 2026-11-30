import 'package:flutter/material.dart';

extension AppPadding on Widget {
  Widget allPadding(double padding) {
    return Padding(padding: EdgeInsets.all(padding), child: this);
  }

  Widget horizontalPadding(double padding) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: 0),
      child: this,
    );
  }

  Widget verticalPadding(double padding) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0, vertical: padding),
      child: this,
    );
  }

  Widget onlyRightPadding(double padding) {
    return Padding(
      padding: EdgeInsetsGeometry.only(
        right: padding,
        bottom: 0,
        top: 0,
        left: 0,
      ),
      child: this,
    );
  }

  Widget onlyLeftPadding(double padding) {
    return Padding(
      padding: EdgeInsetsGeometry.only(
        left: padding,
        bottom: 0,
        top: 0,
        right: 0,
      ),
      child: this,
    );
  }

  Widget onlyTopPadding(double padding) {
    return Padding(
      padding: EdgeInsetsGeometry.only(
        top: padding,
        bottom: 0,
        left: 0,
        right: 0,
      ),
      child: this,
    );
  }

  Widget onlyBottomPadding(double padding) {
    return Padding(
      padding: EdgeInsetsGeometry.only(
        bottom: padding,
        top: 0,
        left: 0,
        right: 0,
      ),
      child: this,
    );
  }
}
