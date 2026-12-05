import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class TabMenu extends StatelessComponent {
  const TabMenu({
    this.classes,
    required this.data,
    required this.selectedIndex,
    required this.onSelect,
    super.key,
  });

  final List<String> data;
  final String? classes;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          "flex max-t-xl:overflow-auto max-t-xl:whitespace-nowrap p-20 items-center gap-20 self-stretch rounded-b-[10px] bg-dark-green-20 l:py-24 l:px-80 t-xl:justify-between d:py-30 d:px-150 d:rounded-b-xl",
      attributes: {'role': 'tablist'},
      [
        for (var i = 0; i < data.length; i++)
          button(
            classes:
                "flex px-12 py-18 cursor-pointer hover:bg-dark-green-25 items-center rounded-md  border-dark-green-30 text-white ${i == selectedIndex ? "border bg-dark-green-25" : ""} $classes}",
            attributes: {
              'role': 'tab',
              'aria-selected': (i == selectedIndex).toString(),
            },
            onClick: () => onSelect(i),
            [Component.text(data[i])],
          ),
      ],
    );
  }
}
