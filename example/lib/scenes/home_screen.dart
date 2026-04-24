/*
 * Created by DavidBilly PK on 9/6/23.
 */
import 'package:flutter/material.dart';
import 'package:pgw_sdk_example/apis/config.dart';
import 'package:pgw_sdk_example/constants.dart';
import 'package:pgw_sdk_example/main.dart';
import 'package:pgw_sdk_example/scenes/webview_screen.dart';

class CustomTabBar extends StatelessWidget {

  static var buildContext;

  const CustomTabBar({super.key});

  List<Widget> buildListTile(List list) {

    List<Widget> listTileArray = [];

    for(var item in list) {

      listTileArray.add(ListTile(
        title: Text(item.$1.$1,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 17.0)),
        subtitle: Text(item.$1.$2),
        leading: const Icon(
          Icons.cloud_outlined,
        ),
        trailing: OutlinedButton(onPressed: () => item.$2(), child: const Text(Constants.titleSubmit)),
      ));
    }

    return listTileArray;
  }

  static void showAlertDialog(String title, String content) {

    showDialog(
      context: buildContext,
      builder: (BuildContext buildContext) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child:Column(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[Text(content)])),
          actions: [OutlinedButton(child: const Text(Constants.titleClose), onPressed: () => Navigator.of(buildContext).pop())],
        );
      },
    );
  }

  static void backPreviousScreen(BuildContext context) {

    Navigator.pop(context);
  }

  static void webViewScreen(String url, String? responseCode) {

    Navigator.of(buildContext).push(MaterialPageRoute(builder: (context) => WebViewScreen(url: url, responseCode: responseCode)));
  }

  @override
  Widget build(BuildContext context) {

    buildContext = buildContext ?? context;

    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(Constants.titleAppName),
          actions: <Widget>[
            IconButton(
              icon: const Icon(
                Icons.settings
              ),
              onPressed: () {

                TextEditingController textEditingController = TextEditingController(text: Config.paymentToken);

                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text('Payment Token: '),
                      content: TextField(
                        controller: textEditingController,
                        maxLines: 10
                      ),
                      actions: <Widget>[
                        TextButton(
                          child: const Text('Cancel'),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        TextButton(
                          child: const Text('Confirm'),
                          onPressed: () {

                            if(textEditingController.text.isNotEmpty) Config.paymentToken = textEditingController.text;

                            Navigator.of(context).pop();
                          },
                        ),
                      ],
                    );
                  },
                );
              },
            )
          ],
          bottom: const TabBar(
            tabs: <Widget>[
              Tab(
                icon: Icon(Icons.info_outlined),
              ),
              Tab(
                icon: Icon(Icons.payment_outlined),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            Center(
              child: ListView(
                children: buildListTile(infoApiList),
              ),
            ),
            Center(
              child: ListView(
                children: buildListTile(paymentApiList),
              ),
            ),
          ],
        ),
      ),
    );
  }
}