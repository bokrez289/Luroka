import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../focus/focusable_button.dart';
import '../focus/focusable_text_field.dart';
import '../i18n/strings.g.dart';
import 'app_icon.dart';
import 'pill_input_decoration.dart';

/// The pill search field the search screens put above their results, with the
/// clear affordance that appears once there is text: RIGHT out of the field
/// lands on it, LEFT goes back, and both escape down into the results.
///
/// [onBack] stays null unless the host wants the back key — a pushed route
/// needs it for its own pop.
class SearchInputField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;

  /// Names the clear button's focus node.
  final String debugLabel;

  final TvTextInputController? tvTextInputController;
  final VoidCallback? onNavigateLeft;
  final VoidCallback? onNavigateRight;
  final VoidCallback? onVoice;
  final bool inline;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateDown;
  final VoidCallback? onEditingComplete;
  final VoidCallback? onBack;

  const SearchInputField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.debugLabel,
    this.tvTextInputController,
    this.onNavigateLeft,
    this.onNavigateRight,
    this.onVoice,
    this.inline = false,
    this.onNavigateUp,
    this.onNavigateDown,
    this.onEditingComplete,
    this.onBack,
  });

  @override
  State<SearchInputField> createState() => _SearchInputFieldState();
}

class _SearchInputFieldState extends State<SearchInputField> {
  late final FocusNode _clearFocusNode = FocusNode(debugLabel: '${widget.debugLabel}.clear');
  final _voiceFocus = FocusNode(debugLabel: 'SearchVoice');

  @override
  void dispose() {
    _clearFocusNode.dispose();
    _voiceFocus.dispose();
    super.dispose();
  }

  void _clearSearch() {
    widget.controller.clear();
    widget.focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final hasText = widget.controller.text.isNotEmpty;
    final voice = widget.onVoice != null;
    final next = voice ? _voiceFocus.requestFocus : widget.onNavigateRight;
    return Padding(
      padding: widget.inline ? EdgeInsets.zero : const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          FocusableTextField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            tvTextInputController: widget.tvTextInputController,
            textInputAction: TextInputAction.search,
            onNavigateLeft: widget.onNavigateLeft,
            onNavigateRight: hasText ? _clearFocusNode.requestFocus : next,
            onNavigateUp: widget.onNavigateUp,
            onNavigateDown: widget.onNavigateDown,
            onEditingComplete: widget.onEditingComplete,
            onBack: widget.onBack,
            decoration: pillInputDecoration(
              context,
              hintText: widget.hintText,
              prefixIcon: const AppIcon(Symbols.search_rounded, fill: 1),
              suffixIcon: hasText || voice ? SizedBox(width: hasText && voice ? 96 : 48) : null,
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasText)
                FocusableButton(
                  focusNode: _clearFocusNode,
                  onPressed: _clearSearch,
                  onNavigateLeft: widget.focusNode.requestFocus,
                  onNavigateRight: next,
                  onNavigateUp: widget.onNavigateUp,
                  onNavigateDown: widget.onNavigateDown,
                  autoScroll: false,
                  child: IconButton(
                    tooltip: t.common.clear,
                    icon: const AppIcon(Symbols.clear_rounded, fill: 1),
                    onPressed: _clearSearch,
                  ),
                ),
              if (voice)
                FocusableButton(
                  focusNode: _voiceFocus,
                  onPressed: widget.onVoice,
                  onNavigateLeft: hasText ? _clearFocusNode.requestFocus : widget.focusNode.requestFocus,
                  onNavigateRight: widget.onNavigateRight,
                  onNavigateUp: widget.onNavigateUp,
                  onNavigateDown: widget.onNavigateDown,
                  autoScroll: false,
                  child: IconButton(
                    tooltip: t.search.voice,
                    icon: const Icon(Icons.mic_rounded),
                    onPressed: widget.onVoice,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
