import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:flutter/material.dart';

typedef SuggestionFetcher<T> = Future<List<T>> Function(String query);
typedef SuggestionBuilder<T> = Widget Function(BuildContext context, T item);

class CustomSearchSuggest<T> extends StatefulWidget {
  const CustomSearchSuggest({
    super.key,
    required this.controller,
    required this.fetchSuggestions,
    required this.itemBuilder,
    required this.onSelected,
    this.hintText,
    this.debounce = const Duration(milliseconds: 400),
    this.suffixIcon,
    this.enabled = true,
    this.validator,
  });

  final TextEditingController controller;
  final SuggestionFetcher<T> fetchSuggestions;
  final SuggestionBuilder<T> itemBuilder;
  final void Function(T) onSelected;
  final String? Function(String?)? validator;

  final String? hintText;
  final Duration debounce;
  final Widget? suffixIcon;
  final bool enabled;

  @override
  State<CustomSearchSuggest<T>> createState() => _CustomSearchSuggestState<T>();
}

class _CustomSearchSuggestState<T> extends State<CustomSearchSuggest<T>> {
  List<T> _suggestions = [];
  bool _loading = false;
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _overlayEntry?.remove();
    super.dispose();
  }

  void _showOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = _createOverlay();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  OverlayEntry _createOverlay() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    return OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          _hideOverlay();
          _focusNode.unfocus();
        },
        child: Stack(
          children: [
            Positioned(
              width: size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, size.height + 4),
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(8),
                  child: _loading
                      ? const Padding(
                          padding: EdgeInsets.all(12),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : _suggestions.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.all(12),
                              child: Text("Không có gợi ý"),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              itemCount: _suggestions.length,
                              itemBuilder: (context, index) {
                                final item = _suggestions[index];
                                return InkWell(
                                  onTap: () {
                                    widget.onSelected(item);
                                    widget.controller.text = item.toString();
                                    _hideOverlay();
                                    _focusNode.unfocus();
                                  },
                                  child: widget.itemBuilder(context, item),
                                );
                              },
                            ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onTextChanged(String query) async {
    if (query.isEmpty) {
      setState(() => _suggestions = []);
      _hideOverlay();
      return;
    }

    setState(() => _loading = true);
    _showOverlay();

    final results = await widget.fetchSuggestions(query);
    if (mounted) {
      setState(() {
        _suggestions = results;
        _loading = false;
      });
      _showOverlay();
    }
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: CustomTextField(
        validator: widget.validator,
        enabled: widget.enabled,
        hintText: widget.hintText,
        controller: widget.controller,
        focusNode: _focusNode,
        onChanged: _onTextChanged,
        onTap: () {
          if (_suggestions.isNotEmpty) {
            _showOverlay();
          }
        },
      ),
    );
  }
}
