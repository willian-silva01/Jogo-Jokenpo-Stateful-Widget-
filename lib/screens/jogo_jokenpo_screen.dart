import 'package:flutter/material.dart';
import 'dart:math';

import '../widgets/jogada_button.dart';

class JogoJokenpoScreen extends StatefulWidget {
  @override
  _JogoJokenpoScreenState createState() => _JogoJokenpoScreenState();
}

class _JogoJokenpoScreenState extends State<JogoJokenpoScreen> {

  static const int PEDRA = 0;
  static const int PAPEL = 1;
  static const int TESOURA = 2;

  int _pontosUsuario = 0;
  int _pontosApp = 0;
  String _textoResultado = "Escolha uma opção abaixo";
  IconData _iconeJogadaApp = Icons.question_mark;
  Color _corDoResultado = Colors.blueGrey;

  IconData _getIconeParaJogada(int jogada) {
    switch (jogada) {
      case PEDRA:
        return Icons.radio_button_checked;
      case PAPEL:
        return Icons.handshake;
      case TESOURA:
        return Icons.content_cut;
      default:
        return Icons.question_mark;
    }
  }
  
  
  void _resetarPlacar() {
    setState(() {
      _pontosUsuario = 0;
      _pontosApp = 0;
      _textoResultado = "Escolha uma opção abaixo";
      _iconeJogadaApp = Icons.question_mark;
      _corDoResultado = Colors.blueGrey;
    });
  }

  void _jogar(int jogadaUsuario) {
    final int jogadaApp = Random().nextInt(3);

    int novosPontosUsuario = _pontosUsuario;
    int novosPontosApp = _pontosApp;
    String novoTextoResultado = "";
    Color novaCorResultado = Colors.grey;
    IconData novoIconeJogadaApp = _getIconeParaJogada(jogadaApp);

    if (jogadaUsuario == jogadaApp) {
      novoTextoResultado = "Empate!";
      novaCorResultado = Colors.grey;
    } else if (
        (jogadaUsuario == PEDRA && jogadaApp == TESOURA) ||
        (jogadaUsuario == PAPEL && jogadaApp == PEDRA) ||
        (jogadaUsuario == TESOURA && jogadaApp == PAPEL)
      ) {
      novoTextoResultado = "Você Venceu!";
      novaCorResultado = Colors.green;
      novosPontosUsuario++;
    } else {
      novoTextoResultado = "Você Perdeu!";
      novaCorResultado = Colors.red;
      novosPontosApp++;
    }

    setState(() {
      _pontosUsuario = novosPontosUsuario;
      _pontosApp = novosPontosApp;
      _textoResultado = novoTextoResultado;
      _iconeJogadaApp = novoIconeJogadaApp;
      _corDoResultado = novaCorResultado;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.gamepad_outlined),
            SizedBox(width: 10),
            Text("Jogo Jo-Ken-Pô"),
          ],
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF1F4C73),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _resetarPlacar,
            tooltip: 'Resetar Placar',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            
            _buildPlacar(),

            Spacer(), 


            _buildAreaResultado(),

            Spacer(), 

            _buildAreaAcao(),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPlacar() {
    return Column(
      children: [
        Text(
          "Placar",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          "Usuário: $_pontosUsuario vs App: $_pontosApp",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F4C73),
          ),
        ),
      ],
    );
  }

  
  Widget _buildAreaResultado() {
    return Column(
      children: [
        Text(
          "Escolha do App:",
          style: TextStyle(fontSize: 18, color: Colors.blueGrey[700]),
        ),
        SizedBox(height: 16),
        Icon(
          _iconeJogadaApp,
          size: 100,
          color: Colors.blueGrey[400],
        ),
        SizedBox(height: 24),
        Text(
          _textoResultado,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: _corDoResultado,
          ),
        ),
      ],
    );
  }


  Widget _buildAreaAcao() {
    return Column(
      children: [
        Text(
          "Faça sua jogada:",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 24),
        
      
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            JogadaButton(
              onTap: () => _jogar(PEDRA), 
              icon: Icons.radio_button_checked,
              label: "Pedra",
            ),
            JogadaButton(
              onTap: () => _jogar(PAPEL), 
              icon: Icons.handshake,
              label: "Papel",
            ),
            JogadaButton(
              onTap: () => _jogar(TESOURA),
              icon: Icons.content_cut,
              label: "Tesoura",
            ),
          ],
        ),
      ],
    );
  }
}