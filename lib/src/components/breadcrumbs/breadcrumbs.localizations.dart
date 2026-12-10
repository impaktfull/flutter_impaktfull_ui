import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/util/localizations/localizations.dart';

class ImpaktfullUiBreadcrumbsLocalizations
    extends ImpaktfullUiComponentLocalizations {
  /// What screen readers read for the breadcrumbs as a whole.
  final String breadcrumbs;

  /// What screen readers read after the title of the last item, the page the
  /// user is on.
  final String currentPage;

  /// The tooltip and semantics label of the `…` that replaces the collapsed
  /// items. Activating it shows them all.
  final String showAll;

  const ImpaktfullUiBreadcrumbsLocalizations({
    this.breadcrumbs = 'Breadcrumbs',
    this.currentPage = 'Current page',
    this.showAll = 'Show the full path',
  });

  static ImpaktfullUiBreadcrumbsLocalizations of(BuildContext context) =>
      ImpaktfullUiLocalizations.of<ImpaktfullUiBreadcrumbsLocalizations>(
          context);

  ImpaktfullUiBreadcrumbsLocalizations copyWith({
    String? breadcrumbs,
    String? currentPage,
    String? showAll,
  }) =>
      ImpaktfullUiBreadcrumbsLocalizations(
        breadcrumbs: breadcrumbs ?? this.breadcrumbs,
        currentPage: currentPage ?? this.currentPage,
        showAll: showAll ?? this.showAll,
      );
}
