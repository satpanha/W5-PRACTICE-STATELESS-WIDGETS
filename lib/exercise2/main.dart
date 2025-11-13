import 'package:flutter/material.dart';

enum ButtonType { primary, secondary, diabled}
enum IconPosition { left, right}

class CustomButton extends StatelessWidget{
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar( title: const Text('Custom Button')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            spacing: 20,
            children: const[
              HobbyButton(label: 'Submit', icon: Icons.check , type: ButtonType.primary, iconPosition: IconPosition.left),
              HobbyButton(label: 'Time', icon: Icons.access_time , type: ButtonType.secondary, iconPosition: IconPosition.right),
              HobbyButton(label: 'Account', icon: Icons.person , type: ButtonType.diabled, iconPosition: IconPosition.right),
            ],
          ),
        ),
      ),
    );
  }
}

class HobbyButton extends StatelessWidget{
  final String label;
  final IconData icon;
  final ButtonType type;
  final IconPosition iconPosition;

  const HobbyButton({
    super.key,
    required this.label,
    required this.icon,
    required this.type,
    required this.iconPosition,
  });

  Color get _buttonColor {
    switch (type){
      case ButtonType.primary:
        return Colors.blue;
      case ButtonType.secondary:
        return Colors.green;
      case ButtonType.diabled:
        return Colors.grey;
    }
  }

  Color get _textColor => type == ButtonType.diabled ? Colors.grey.shade700 : Colors.white;

  @override
  Widget build(BuildContext context) {
    final iconWidget = Icon(icon, color: _textColor);
    final textWidget = Text(
      label,
      style: TextStyle(
        color: _textColor,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: _buttonColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: iconPosition == IconPosition.left 
          ? [iconWidget, SizedBox(width: 12), textWidget] 
          : [textWidget, SizedBox(width: 12,), iconWidget ],
      ),
    );
  }
}

