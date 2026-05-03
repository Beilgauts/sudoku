import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: SudokuUI()));

class SudokuUI extends StatelessWidget {
  const SudokuUI({super.key});

  final List<List<String>> board = const [
    ['5', '3', '', '', '7', '', '', '', ''],
    ['6', '', '', '1', '9', '5', '', '', ''],
    ['', '9', '8', '', '', '', '', '6', ''],
    ['8', '', '', '', '6', '', '', '', '3'],
    ['4', '', '', '8', '', '3', '', '', '1'],
    ['7', '', '', '', '2', '', '', '', '6'],
    ['', '6', '', '', '', '', '2', '8', ''],
    ['', '', '', '4', '1', '9', '', '', '5'],
    ['', '', '', '', '8', '', '', '7', '9'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: AspectRatio(
              aspectRatio: 1.0,
              child: Column(
                children: List.generate(9, (row) => _buildRow(row)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(int row) {
    return Expanded(
      child: Row(
        children: List.generate(9, (col) => _buildCell(row, col)),
      ),
    );
  }

  Widget _buildCell(int row, int col) {
    double topWidth = row % 3 == 0 ? 2.0 : 0.5;
    double leftWidth = col % 3 == 0 ? 2.0 : 0.5;
    double bottomWidth = row == 8 ? 2.0 : 0.0;
    double rightWidth = col == 8 ? 2.0 : 0.0;

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.black, width: topWidth),
            left: BorderSide(color: Colors.black, width: leftWidth),
            bottom: BorderSide(color: Colors.black, width: bottomWidth),
            right: BorderSide(color: Colors.black, width: rightWidth),
          ),
        ),
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Text(
                board[row][col],
                style: TextStyle(
                  fontSize: constraints.maxHeight * 0.6,
                  color: Colors.black,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
