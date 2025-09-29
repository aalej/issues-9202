import 'package:example_test_app/dataconnect_generated/default.dart';
import 'package:example_test_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  DefaultConnector.instance.dataConnect
      .useDataConnectEmulator('127.0.0.1', 9399);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final textController = TextEditingController();

  Future<void> createUser() async {
    int seconds = (DateTime.now().millisecondsSinceEpoch / 1000).floor();
    Timestamp timestamp = Timestamp(0, seconds);
    await DefaultConnector.instance
        .createUser(name: textController.value.text, createdAt: timestamp)
        .execute();
    print("Created user");
  }

  Future<void> listAllUsers() async {
    var response = await DefaultConnector.instance.listEverything().execute();
    for (var user in response.data.users) {
      print("---- USER INFO ----");
      print(user.name);
      print(user.createdAt.seconds);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 64.0),
              child: TextField(
                controller: textController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  labelText: 'Enter Sample name',
                  hintText: 'e.g., Jane Doe',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.person),
                ),
              ),
            ),
            ElevatedButton(
                onPressed: createUser, child: const Text("Create User")),
            ElevatedButton(
                onPressed: listAllUsers, child: const Text("List Users"))
          ],
        ),
      ),
    );
  }
}
