import 'package:connect_api/screens/control_panel.dart';
import 'package:flutter/material.dart';

class info extends StatelessWidget {
  const info({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    String myText =
        "As a result of the rapid technological development and the development of the chatbot concept, the time and effort it can save. Many specialized studies have appeared to do the creation and development of chatbots by relying on artificial intelligence. (AI) and Natural Language Processing make the bot smarter, which results in better service for the user. Education chatbots improve the correspondence, incremen t profitability, and limit vagueness from communications. The project aims to build a chatbot to facilitate the process of accessing information related to student inquiries towards admission, registration, and the university itself. The motivation behind this project is the work of a Chatbot with the aim of helping students and prospective parents with university admission inquiries in a reliable, timely and efficient manner. In addition, the cost of making inquiries is greatly reduced as information can b e obtained instantly and anywhere, and the admissions officer's workload is reduced as the chatbot can respond to essential information thus reducing the number of calls and mails that have to be answered. The adoption of this solution will improve the qua lity and efficiency of realdelivery in the education sector.  time service. ";
    String mytitle = 'Abstract';
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
            // centerTitle: mytitle,
            backgroundColor: Colors.purple,
            title: const Text('Abstract'),
            actions: [
              IconButton(
                  icon: const Icon(Icons.arrow_forward_ios,
                      color: Colors.white, size: 24.0),
                  onPressed: () {
                    Navigator.pop(context);
                  })

              // Directionality(
              //   textDirection: TextDirection.rtl,
              //   child: BackButton(Navigator.pop(context)),
              // )

              // IconButton(
              //   icon: Icon(Icons.arrow_back),
              //   onPressed: () {
              //     Navigator.pop(context);
              //   },
              // ),
            ]),
        body: Center(
          child: Text(myText),
        ),
      ),
    );
  }
}
