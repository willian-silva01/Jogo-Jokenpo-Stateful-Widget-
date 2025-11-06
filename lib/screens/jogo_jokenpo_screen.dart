import 'package:flutter/material.dart';
import 'dart:math';

import '../widgets/jogada_button.dart';

class JogoJokenpoScreen extends StatefulWidget {
  const JogoJokenpoScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _JogoJokenpoScreenState createState() => _JogoJokenpoScreenState();
}

class _JogoJokenpoScreenState extends State<JogoJokenpoScreen> {

  static const int pedra = 0;
  static const int papel = 1;
  static const int tesoura = 2;

  int _pontosUsuario = 0;
  int _pontosApp = 0;
  String _textoResultado = "Escolha uma opção abaixo";
  IconData _iconeJogadaApp = Icons.question_mark;
  Color _corDoResultado = Colors.blueGrey;

  IconData _getIconeParaJogada(int jogada) {
    switch (jogada) {
      case pedra:
        return Icons.radio_button_checked;
      case papel:
        return Icons.handshake;
      case tesoura:
        return Icons.content_cut;
      default:
        return Icons.question_mark;
    }
  }
  
  // Função para resetar o placar
  void _resetarPlacar() {
    setState(() {
      _pontosUsuario = 0;
      _pontosApp = 0;
      _textoResultado = "Escolha uma opção abaixo";
      _iconeJogadaApp = Icons.question_mark;
      _corDoResultado = Colors.blueGrey;
    });
  }

  // Função para realizar jogada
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
        (jogadaUsuario == pedra && jogadaApp == tesoura) ||
        (jogadaUsuario == papel && jogadaApp == pedra) ||
        (jogadaUsuario == tesoura && jogadaApp == papel)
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

  // Construindo a tela
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.gamepad_outlined),
            SizedBox(width: 10),
            Text("Jogo Jo-Ken-Pô")
          ],
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF1F4C73),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _resetarPlacar,
            tooltip: 'Resetar Placar',
            color: Colors.black54,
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

  // Placar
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

  // Resultado da jogada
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

  // Jogada do usuário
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
              onTap: () => _jogar(pedra), 
              icon: Icons.radio_button_checked,
              label: "pedra",
            ),
            JogadaButton(
              onTap: () => _jogar(papel), 
              icon: Icons.handshake,
              label: "papel",
            ),
            JogadaButton(
              onTap: () => _jogar(tesoura),
              icon: Icons.content_cut,
              label: "tesoura",
            ),
          ],
        ),
      ],
    );
  }
}