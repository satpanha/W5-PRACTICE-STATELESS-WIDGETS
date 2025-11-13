import 'package:flutter/material.dart';

void main() {
  runApp(AlignmentDemo());
}

class AlignmentDemo extends StatelessWidget {
  const AlignmentDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[300],
        appBar: AppBar(title: const Text('Axis Alignment Demo')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'Column Example',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Container(
                height: 200,
                color: Colors.blue[50],
                child: Column(

                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    demoBox('A', Colors.red),
                    demoBox('B', Colors.green),
                    demoBox('C', Colors.blue),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Row Example',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Container(
                height: 150,
                color: Colors.orange[50],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    demoBox('1', Colors.purple),
                    demoBox('2', Colors.teal),
                    demoBox('3', Colors.amber),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget demoBox(String label, Color color) {
    return Container(
      width: 60,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 24),
      ),
    );
  }
}
