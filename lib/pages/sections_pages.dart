import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../widgets/panel.dart';

typedef _Col = DataColumn;
typedef _Cell = DataCell;

Widget _spacerH(double h) => SizedBox(height: h);

class _StandardListSection extends StatelessWidget {
  final List<_Col> columns;
  final List<List<_Cell>> rows;
  final String tableTitle;
  final IconData tableIcon;

  const _StandardListSection({
    required this.columns,
    required this.rows,
    required this.tableTitle,
    required this.tableIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Panel(
      title: tableTitle,
      leadingIcon: tableIcon,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: columns,
          rows: rows.map((cells) => DataRow(cells: cells)).toList(),
          headingTextStyle: Theme.of(context).textTheme.labelLarge,
          dataRowMinHeight: 44,
          dataRowMaxHeight: 56,
          border: TableBorder.symmetric(
            inside: BorderSide(
              // ✅ usa o método novo, compatível com o SDK atual
              color:
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.06),
            ),
          ),
          columnSpacing: 24,
        ),
      ),
    );
  }
}

class _FiltersBar extends StatelessWidget {
  final String hint;

  // ✅ removido “extra” porque não é usado em nenhum lugar
  const _FiltersBar({required this.hint});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Row(
      children: [
        SearchField(hint: hint),
        const SizedBox(width: 8),
        FilterChip(
          label: Text(t.text('today')),
          selected: true,
          onSelected: (_) {},
        ),
        const SizedBox(width: 8),
        FilterChip(
          label: const Text('30d'),
          selected: false,
          onSelected: (_) {},
        ),
        const Spacer(),
      ],
    );
  }
}
