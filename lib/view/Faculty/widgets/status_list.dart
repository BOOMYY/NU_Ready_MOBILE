import 'package:flutter/material.dart';


class Status_List extends StatelessWidget {
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          PaginatedDataTable(
            header: Text('Students Status'),
            rowsPerPage: 4,
            columns: [
              DataColumn(label: Text('Name')),
              DataColumn(label: Text('Location')),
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
                    color: Colors.green,
                    child: Text('MARK AS SAFE'),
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
                    color: Colors.red,
                    child: Text('NEED ATTENTION'),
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
      this.valueC,
      );

  final String valueA;
  final String valueB;
  final String valueC;

  bool selected = false;
}

class _DataSource extends DataTableSource {
  _DataSource(this.context) {
    _rows = <_Row>[
      _Row('John Wyatt', 'Main 4th flr.', 'Not Safe'),
      _Row('Bucky Barnes',  'Main 4th flr.', 'Not Safe'),
      _Row('Helmut Zemo',  'Main 4th flr.', 'Not Safe'),
      _Row('Clint Barton',  'Main 4th flr.', 'Not Safe'),
      _Row('Tony Stark',  'Main 4th flr.', 'Not Safe'),
      _Row('Wanda Maximoff',  'Main 4th flr.', 'Not Safe'),
      _Row('Natasha',  'Main 4th flr.', 'Not Safe'),
      _Row('Hulk Banner',  'Main 4th flr.', 'Not Safe'),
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
        DataCell(Text(row.valueC)),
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


