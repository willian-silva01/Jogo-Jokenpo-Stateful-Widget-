import 'package:flutter/material.dart';

class JogadaButton extends StatelessWidget {
  
  final VoidCallback onTap; 
  final IconData icon;     
  final String label;      


  const JogadaButton({
    Key? key,
    required this.onTap,
    required this.icon,
    required this.label,
  }) : super(key: key);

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