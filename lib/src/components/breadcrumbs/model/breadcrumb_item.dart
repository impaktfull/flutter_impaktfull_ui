import 'package:flutter/foundation.dart';
import 'package:impaktfull_ui/src/models/asset.dart';

/// One page of the path an `ImpaktfullUiBreadcrumbs` shows.
@immutable
class ImpaktfullUiBreadcrumbItem {
  /// The name of the page.
  final String title;

  /// Called when the item is tapped, or activated with enter or space. An
  /// item without one is not a link. The last item is the current page and
  /// is never a link.
  final VoidCallback? onTap;

  /// An optional asset before the [title], e.g. a home icon for the first
  /// item.
  final ImpaktfullUiAsset? leading;

  const ImpaktfullUiBreadcrumbItem({
    required this.title,
    this.onTap,
    this.leading,
  });
}
