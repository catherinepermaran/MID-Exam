import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Homepage of Coffee'),
        backgroundColor: Colors.brown,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg?cs=srgb&dl=pexels-chevanon-302899.jpg&fm=jpg',
              width: 300,
              height: 300,
            ),
            const SizedBox(height: 30),
            const Text(
              'Homepage of Coffee',
              style: TextStyle(
                fontSize:40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ]
        )
      )
    );
  }
}