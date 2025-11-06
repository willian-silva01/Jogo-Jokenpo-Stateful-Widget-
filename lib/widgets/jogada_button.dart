import 'package:flutter/material.dart';

class JogadaButton extends StatelessWidget {
  
  final VoidCallback onTap; 
  final IconData icon;     
  final String label;      

  // Botão para realizar jogada
  const JogadaButton({
    super.key,
    required this.onTap,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 60, color: Colors.blue[800]),
          SizedBox(height: 8),
          Text(label, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}