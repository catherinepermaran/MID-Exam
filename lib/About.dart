import 'package:flutter/material.dart';

class About extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        title: Text('About'),
    backgroundColor: Colors.brown,
    centerTitle: true,
    ),
        body: Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network('https://cdn.britannica.com/69/152569-131-616C013D/coffee-beans-ground-cup.jpg',
                    width: 300,
                    height: 300,
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'About Our Coffee',
                    style: TextStyle(
                      fontSize:40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                const SizedBox(height: 20),

                const Text(
                  'Coffee is a beverage brewed from roasted, ground coffee beans. Darkly colored, bitter, and slightly acidic, coffee has a stimulating effect on humans, primarily due to its caffeine content, but decaffeinated coffee is also commercially available. There are also various coffee substitutes.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ),
                ],
            ),
        ),
    );
  }
}