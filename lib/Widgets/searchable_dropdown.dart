import 'package:flutter/material.dart';

class SearchableDropdown<T> extends StatelessWidget {
  const SearchableDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.value,
    this.hintText = 'Search and select',
    this.validator,
    this.enabled = true,
  });

  final String label;
  final String hintText;
  final List<T> items;
  final String Function(T item) itemLabel;
  final ValueChanged<T?> onChanged;
  final T? value;
  final String? Function(T?)? validator;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return FormField<T>(
      initialValue: value,
      validator: validator,
      builder: (field) {
        return LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownMenu<T>(
                  width: constraints.maxWidth,
                  enabled: enabled,
                  enableFilter: true,
                  enableSearch: true,
                  requestFocusOnTap: true,
                  initialSelection: value,
                  label: Text(label),
                  hintText: hintText,
                  leadingIcon: const Icon(Icons.search),
                  dropdownMenuEntries: items
                      .map(
                        (item) => DropdownMenuEntry<T>(
                          value: item,
                          label: itemLabel(item),
                        ),
                      )
                      .toList(growable: false),
                  onSelected: (selected) {
                    field.didChange(selected);
                    onChanged(selected);
                  },
                ),
                if (field.hasError)
                  Padding(
                    padding: const EdgeInsets.only(left: 12, top: 6),
                    child: Text(
                      field.errorText!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}
