import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/src/components/asset/asset_widget.dart';
import 'package:impaktfull_ui/src/components/input_field/input_field.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback.dart';
import 'package:impaktfull_ui/src/components/tag_input_field/tag_input_field.localizations.dart';
import 'package:impaktfull_ui/src/components/tag_input_field/tag_input_field_style.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'tag_input_field.localizations.dart';
export 'tag_input_field_style.dart';

/// An input field where what the user types becomes tags: `flutter ×`
/// `dart ×`.
///
/// Enter or a comma turns the text into a tag, backspace in an empty field
/// removes the last tag, and every tag has a remove button. With
/// [suggestions], the ones that contain the typed text show below the field;
/// a tap adds one.
///
/// ```dart
/// ImpaktfullUiTagInputField(
///   label: 'Topics',
///   placeholder: 'Add a topic',
///   value: _topics,
///   suggestions: const ['flutter', 'dart', 'firebase'],
///   onChanged: (value) => setState(() => _topics = value),
/// )
/// ```
///
/// The field is an [ImpaktfullUiInputField] and looks like one: it follows
/// the [ImpaktfullUiInputFieldTheme]. The [ImpaktfullUiTagInputFieldTheme]
/// styles the tags and the suggestions. A tag is added once: the same text
/// twice is ignored, as is an empty text.
class ImpaktfullUiTagInputField extends StatefulWidget {
  /// The tags.
  final List<String> value;

  /// Called with the new tags when the user adds or removes one. The field
  /// is disabled when this is null.
  final ValueChanged<List<String>>? onChanged;

  /// The text above the field.
  final String? label;

  /// The text in the field while it is empty.
  final String? placeholder;

  /// A text below the field.
  final String? hint;

  /// An error below the field, instead of the [hint].
  final String? error;

  /// The texts to suggest: the ones that contain what the user typed (case
  /// insensitive) and are not a tag yet show below the field.
  final List<String> suggestions;

  /// The most suggestions to show at once.
  final int maxSuggestions;

  /// The focus node of the text field.
  final FocusNode? focusNode;

  /// The texts of the field. Defaults to the localizations of the app.
  final ImpaktfullUiTagInputFieldLocalizations? localizations;

  final ImpaktfullUiTagInputFieldTheme? theme;

  const ImpaktfullUiTagInputField({
    required this.value,
    required this.onChanged,
    this.label,
    this.placeholder,
    this.hint,
    this.error,
    this.suggestions = const [],
    this.maxSuggestions = 5,
    this.focusNode,
    this.localizations,
    this.theme,
    super.key,
  });

  @override
  State<ImpaktfullUiTagInputField> createState() =>
      _ImpaktfullUiTagInputFieldState();
}

class _ImpaktfullUiTagInputFieldState extends State<ImpaktfullUiTagInputField> {
  final _controller = TextEditingController();
  FocusNode? _ownFocusNode;

  /// Whether the field or one of its suggestions has the focus.
  var _hasFocusWithin = false;

  FocusNode get _focusNode =>
      widget.focusNode ?? (_ownFocusNode ??= FocusNode());

  bool get _isEnabled => widget.onChanged != null;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    _ownFocusNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) {
        final localizations = widget.localizations ??
            ImpaktfullUiTagInputFieldLocalizations.of(context);
        final dimens = componentTheme.dimens;
        final suggestions = _filteredSuggestions;
        return Focus(
          canRequestFocus: false,
          skipTraversal: true,
          includeSemantics: false,
          onFocusChange: (hasFocus) =>
              setState(() => _hasFocusWithin = hasFocus),
          onKeyEvent: _onKeyEvent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ImpaktfullUiInputField(
                label: widget.label,
                placeholder: widget.value.isEmpty ? widget.placeholder : null,
                hint: widget.hint,
                error: widget.error,
                // The field owns its text: a tag leaves it, the value of the
                // app is the list of tags.
                value: null,
                controller: _controller,
                focusNode: _focusNode,
                onChanged: _isEnabled ? _onChanged : null,
                onSubmitted: _isEnabled ? _onSubmitted : null,
                topBuilder: widget.value.isEmpty
                    ? null
                    : (context) => Wrap(
                          spacing: dimens.tagSpacing,
                          runSpacing: dimens.tagRunSpacing,
                          children: [
                            for (final tag in widget.value)
                              _buildTag(componentTheme, localizations, tag),
                          ],
                        ),
              ),
              if (suggestions.isNotEmpty) ...[
                SizedBox(height: dimens.suggestionsSpacing),
                _buildSuggestions(componentTheme, suggestions),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildTag(
    ImpaktfullUiTagInputFieldTheme componentTheme,
    ImpaktfullUiTagInputFieldLocalizations localizations,
    String tag,
  ) {
    final colors = componentTheme.colors;
    final dimens = componentTheme.dimens;
    return Container(
      padding: dimens.tagPadding,
      decoration: BoxDecoration(
        color: colors.tagBackground,
        borderRadius: dimens.tagBorderRadius,
        border: Border.all(
          color: colors.tagBorder,
          width: dimens.tagBorderWidth,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              tag,
              style:
                  componentTheme.textStyles.tag.copyWith(color: colors.tagText),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (_isEnabled) ...[
            SizedBox(width: dimens.removeSpacing),
            Semantics(
              container: true,
              button: true,
              label: localizations.removeTag(tag),
              child: ImpaktfullUiTouchFeedback(
                onTap: () => _removeTag(tag),
                borderRadius: dimens.tagBorderRadius,
                child: Padding(
                  padding: dimens.removePadding,
                  child: ImpaktfullUiAssetWidget(
                    asset: componentTheme.assets.remove,
                    size: dimens.removeIconSize,
                    color: colors.remove,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSuggestions(
    ImpaktfullUiTagInputFieldTheme componentTheme,
    List<String> suggestions,
  ) {
    final colors = componentTheme.colors;
    final dimens = componentTheme.dimens;
    // A tap on a suggestion does not take the focus out of the text field
    // (which would hide the suggestions before the tap is done).
    return TextFieldTapRegion(
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: colors.suggestionsBackground,
          borderRadius: dimens.suggestionsBorderRadius,
          border: Border.all(
            color: colors.suggestionsBorder,
            width: dimens.suggestionsBorderWidth,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final suggestion in suggestions)
              Semantics(
                container: true,
                button: true,
                child: ImpaktfullUiTouchFeedback(
                  onTap: () => _onSuggestionTapped(suggestion),
                  child: Padding(
                    padding: dimens.suggestionPadding,
                    child: Text(
                      suggestion,
                      style: componentTheme.textStyles.suggestion,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// The suggestions that contain the typed text and are not a tag yet, only
  /// while the user types in the field.
  List<String> get _filteredSuggestions {
    final query = _controller.text.trim().toLowerCase();
    if (!_isEnabled || !_hasFocusWithin || query.isEmpty) return const [];
    return widget.suggestions
        .where((suggestion) =>
            !widget.value.contains(suggestion) &&
            suggestion.toLowerCase().contains(query))
        .take(widget.maxSuggestions)
        .toList();
  }

  /// The text field changed: rebuild the suggestions.
  void _onTextChanged() {
    if (mounted) setState(() {});
  }

  /// A comma ends a tag: the text before it becomes a tag (more than one when
  /// a text with commas is pasted), the text after it stays in the field.
  void _onChanged(String text) {
    if (!text.contains(',')) return;
    final parts = text.split(',');
    final rest = parts.removeLast();
    _addTags(parts);
    _controller.value = TextEditingValue(
      text: rest,
      selection: TextSelection.collapsed(offset: rest.length),
    );
  }

  /// Enter ends a tag. The field keeps the focus to type the next one.
  void _onSubmitted(String text) {
    _addTags([text]);
    _controller.clear();
    _focusNode.requestFocus();
  }

  void _onSuggestionTapped(String suggestion) {
    _addTags([suggestion]);
    _controller.clear();
    _focusNode.requestFocus();
  }

  void _addTags(Iterable<String> texts) {
    final onChanged = widget.onChanged;
    if (onChanged == null) return;
    final value = [...widget.value];
    for (final text in texts) {
      final tag = text.trim();
      if (tag.isEmpty || value.contains(tag)) continue;
      value.add(tag);
    }
    if (value.length == widget.value.length) return;
    onChanged(value);
  }

  void _removeTag(String tag) {
    final onChanged = widget.onChanged;
    if (onChanged == null) return;
    onChanged([
      for (final other in widget.value)
        if (other != tag) other,
    ]);
  }

  /// Backspace in an empty text field removes the last tag.
  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (!_isEnabled || !_focusNode.hasPrimaryFocus) {
      return KeyEventResult.ignored;
    }
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey != LogicalKeyboardKey.backspace) {
      return KeyEventResult.ignored;
    }
    if (_controller.text.isNotEmpty || widget.value.isEmpty) {
      return KeyEventResult.ignored;
    }
    _removeTag(widget.value.last);
    return KeyEventResult.handled;
  }
}
