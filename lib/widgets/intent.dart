import 'package:flutter/material.dart';

import '../controller.dart';
import '../screens/details_screen.dart';
import '../screens/post_model.dart';

class IntentWidget extends StatelessWidget {
  const IntentWidget(this.intents, {super.key});
  final List<User> intents;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 180,
        childAspectRatio: 1,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      itemCount: intents.length,
      itemBuilder: (context, i) => InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsScreen(intents[i])),
        ),
        child: Stack(
          children: [
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                intents[i].tag,
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Controller.showDeleteDialog(context, intents[i]);
                    },
                    icon: const Icon(Icons.delete, color: Colors.red, size: 50),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
