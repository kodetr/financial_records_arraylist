import 'package:financial_records/shared/shared_preferences.dart';
import 'package:financial_records/shared/theme.dart';
import 'package:flutter/material.dart';

class AvatarPage extends StatelessWidget {
  const AvatarPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: blackColor),
          onPressed: () => Navigator.pushNamed(context, '/profile'),
        ),
        title: const Text(
          'Pilih Avatar',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 30,
            crossAxisSpacing: 30,
            childAspectRatio: 1,
          ),
          itemCount: 11,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                SharedPrefUtils.saveNameImage('image-${index + 1}');
                // print('image-${index + 1}.png');
                Navigator.pushNamed(context, '/profile');
              },
              child: Image.asset(
                'assets/image-${index + 1}.png',
              ),
            );
          },
        ),
      ),
    );
  }
}
