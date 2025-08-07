import 'package:flutter/material.dart';
import 'package:calculator/result_page.dart'; // Make sure result_page.dart exists

void main() {
  runApp(TicTacToeGame());
}

class TicTacToeGame extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe',
      theme: ThemeData.dark(),
      home: GameBoard(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GameBoard extends StatefulWidget {
  @override
  _GameBoardState createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  List<String> board = List.generate(9, (_) => '');
  bool xTurn = true;
  String winner = '';

  void _handleTap(int index) {
    if (board[index] != '' || winner != '') return;

    setState(() {
      board[index] = xTurn ? 'X' : 'O';
      xTurn = !xTurn;
      winner = _checkWinner();
    });

    if (winner != '') {
      Future.delayed(Duration(milliseconds: 300), () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResultPage(
              result: winner == 'Draw' ? "It's a Draw!" : "$winner Wins!",
            ),
          ),
        ).then((_) => _resetGame());
      });
    }
  }

  String _checkWinner() {
    List<List<int>> winPositions = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6]
    ];

    for (var pos in winPositions) {
      String a = board[pos[0]];
      String b = board[pos[1]];
      String c = board[pos[2]];
      if (a != '' && a == b && b == c) {
        return a;
      }
    }

    if (!board.contains('')) {
      return 'Draw';
    }

    return '';
  }

  void _resetGame() {
    setState(() {
      board = List.generate(9, (_) => '');
      xTurn = true;
      winner = '';
    });
  }

  Widget _buildCell(int index) {
    return GestureDetector(
      onTap: () => _handleTap(index),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 2),
        ),
        child: Center(
          child: Text(
            board[index],
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: board[index] == 'X' ? Colors.orange : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tic Tac Toe'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Text(
            winner == ''
                ? '${xTurn ? 'X' : 'O'} Turn'
                : winner == 'Draw'
                    ? 'It\'s a Draw!'
                    : '$winner Wins!',
            style: TextStyle(fontSize: 28),
          ),
          SizedBox(height: 20),
          Center(
            child: Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(8),
              height: 360,
              width: 360,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black, width: 4),
                borderRadius: BorderRadius.circular(16),
              ),
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
                ),
                itemCount: 9,
                itemBuilder: (_, index) => _buildCell(index),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: _resetGame,
            child: Text('Reset Game'),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
