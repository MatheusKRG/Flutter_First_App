import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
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
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has

      _counter++;
    });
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
            CircleAvatar(radius: 100, backgroundImage: AssetImage('')),
            Padding(padding: const EdgeInsets.all(5.0)),
            const Text('Nome: Matheus'),
            Padding(padding: const EdgeInsets.all(5.0)),
            const Text('Função: AAAAAAAA'),
            Padding(padding: const EdgeInsets.all(5.0)),
            Center(
              child: Container(
                margin: EdgeInsets.all(5.0),
                height: 200,
                child: Center(
                  child: ListView(
                    children: const <Widget>[
                      ListTile(title: ElementoLista('Habilidades')),
                      ListTile(title: ElementoLista('SOCORRO')),
                      ListTile(title: ElementoLista('COMO QUE ALINHA????')),
                      ListTile(title: ElementoLista('COMO QUE CENTRALIZA????')),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ElementoLista extends StatelessWidget {
  const ElementoLista(this.texto, {super.key});

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(texto), heightFactor: 0.3,);
  }
}
