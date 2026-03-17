import 'package:flutter/material.dart';
import 'InputPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Analise do Preco do Etanol',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Verificar'),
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
  double? precoGasolina = 0;
  double? precoEtanol = 0;
  String result = '';

  final TextEditingController _precoGas = TextEditingController();
  final TextEditingController _precoEta = TextEditingController();

  void _calcularTaxa() {
    setState(() {
      var gas = double.tryParse(_precoGas.text);
      var eta = double.tryParse(_precoEta.text);

      if (gas != null && eta != null){
        double p = double.parse((eta/gas * 100).toStringAsFixed(2));

        if (p <= 70){
          result = 'O valor do Etanol está ${p}% do preço da gasolina, compensa abastecer com etanol';
        } else {
          result = 'O valor do Etanol está ${p}% do preço da gasolina, não compensa abastecer com etanol';
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title, style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        leading: Builder(
          builder: (context) => IconButton(
        icon: Icon(Icons.menu),
        onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
        DrawerHeader(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.inversePrimary,
          ),
          child: Text(
            'Atividades',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        ),
        Container(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => MyHomePage(title: 'Atividade 1'))),
                child: Row(
                  children: [
                    Icon(Icons.oil_barrel, color: Colors.black),
                    SizedBox(width: 16),
                    Text('Atividade 1: Combustivel', style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              SizedBox(height: 16),
              GestureDetector(
                onTap: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => InputPage())),
                child: Row(
                  children: [
                    Icon(Icons.inbox_rounded, color: Colors.black),
                    SizedBox(width: 16),
                    Text('Atividade 2: Inputs', style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
  body: Padding(
    padding: EdgeInsets.symmetric(horizontal: 24),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTextInput(label: 'Preço da Gasolina', controller: _precoGas, keyboard: TextInputType.phone),
              SizedBox(height: 12,),
              _buildTextInput(label: 'Preço do Etanol', controller: _precoEta, keyboard: TextInputType.phone),
              SizedBox(height: 24,),
              Text(
                result,
                style: TextStyle(color: Colors.black, fontSize: 18),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _calcularTaxa,
        child: const Icon(Icons.oil_barrel),
      ),
    );
  }

  Widget _buildTextInput({required String label, TextEditingController? controller, TextInputType? keyboard}){
    return Column(
      children: [
        Text(label,), 
        SizedBox(height: 12,),
        TextField(
          controller: controller,
          keyboardType: keyboard,
          decoration: InputDecoration(
            isDense: true,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 4),
            ),
          ),
        ),
      ]
    );
  }
}
