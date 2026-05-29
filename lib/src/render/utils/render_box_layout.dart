
import 'package:flutter/rendering.dart';

extension RenderBoxLayout on RenderBox {
  /// Returns the size of render box given the provided [BoxConstraints].
  ///
  /// The `dry` flag indicates that no real layout pass but only a dry
  /// layout pass should be executed on the render box.
  /// Defaults to true.
  Size getLayoutSize(BoxConstraints constraints, {bool dry = true}) {
    if (dry) {
      return this.getDryLayout(constraints);
    } else {
      this.layout(constraints, parentUsesSize: true);
      // Guard: layout() may complete without setting size when performLayout()
      // throws internally (e.g. during document switch with deactivated elements).
      // Flutter's _debugReportException logs the error but does not rethrow,
      // so layout() returns normally while _size remains null.
      return this.hasSize ? this.size : Size.zero;
    }
  }
}
