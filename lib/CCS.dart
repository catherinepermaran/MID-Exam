import 'package:flutter/material.dart';

class CCS extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('College Of Computer Studies'),
        backgroundColor: Colors.grey,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://grc.edu.ph/wp-content/uploads/elementor/thumbs/it-outu8f4vazq9hp49ntbuxv3pe85vgr5rndrar3lmiw.jpg',
              width: 300,
              height: 300,
            ),
            const SizedBox(height: 30),
            const Text(
              'College Of Computer Studies',
              style: TextStyle(
                fontSize:40,
               fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

              const Text(
                'The BS Information Technology program includes the study of the utilization of both hardware and software technologies involving planning, installing, customizing, operating, managing and administering; and maintaining information technology infrastructure that provides computing solutions to address the needs of an organization.',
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