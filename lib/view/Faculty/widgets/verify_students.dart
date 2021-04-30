import 'package:flutter/material.dart';

class Verify_Students extends StatelessWidget {
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          PaginatedDataTable(
            header: Text('Verify Students'),
            rowsPerPage: 4,
            columns: [
              DataColumn(label: Text('Name')),
              DataColumn(label: Text('Status')),

            ],
            source: _DataSource(context),
          ),
          SizedBox(
            height: 30.0,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(3.0),
                  child: FlatButton(
                    onPressed: () {
//                      CODE
                    },
                    height: 50,
                    textColor: Colors.white,
                    color: Colors.red,
                    child: Text('DELETE'),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(3.0),
                  child: FlatButton(
                    onPressed: () {
//                     CODE
                    },
                    height: 50,
                    textColor: Colors.white,
                    color: Colors.green,
                    child: Text('VERIFY STUDENTS'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Row {
  _Row(
      this.valueA,
      this.valueB,
      );

  final String valueA;
  final String valueB;

  bool selected = false;
}

class _DataSource extends DataTableSource {
  _DataSource(this.context) {
    _rows = <_Row>[
      _Row('John Wyatt',  'Not Safe'),
      _Row('Bucky Barnes',   'Not Safe'),
      _Row('Helmut Zemo',   'Not Safe'),
      _Row('Clint Barton',  'Not Safe'),
      _Row('Tony Stark',   'Not Safe'),
      _Row('Wanda Maximoff',   'Not Safe'),
      _Row('Natasha',   'Not Safe'),
      _Row('Hulk Banner',  'Not Safe'),
    ];
  }

  final BuildContext context;
  List<_Row> _rows;

  int _selectedCount = 0;

  @override
  DataRow getRow(int index) {
    assert(index >= 0);
    if (index >= _rows.length) return null;
    final row = _rows[index];
    return DataRow.byIndex(
      index: index,
      selected: row.selected,
      onSelectChanged: (value) {
        if (row.selected != value) {
          _selectedCount += value ? 1 : -1;
          assert(_selectedCount >= 0);
          row.selected = value;
          notifyListeners();
        }
      },
      cells: [
        DataCell(Text(row.valueA)),
        DataCell(Text(row.valueB)),
      ],
    );
  }

  @override
  int get rowCount => _rows.length;

  @override
  bool get isRowCountApproximate => false;

  @override
  int get selectedRowCount => _selectedCount;
}