import 'package:flutter/material.dart';
import 'formulario_page.dart';
import 'registro.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Centro de Reciclagem',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Registro> _registros = [
    Registro(material: 'Papel', origem: 'Escola', setor: 'Triagem'),
  ];

  Future<void> _abrirFormulario({Registro? registro, int? index}) async {
    final resultado = await Navigator.push<Registro>(
      context,
      MaterialPageRoute(
        builder: (context) => FormularioPage(registro: registro),
      ),
    );

    if (resultado != null) {
      setState(() {
        if (index == null) {
          _registros.add(resultado);
        } else {
          _registros[index] = resultado;
        }
      });
    }
  }

  void _removerRegistro(int index) {
    setState(() {
      _registros.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Centro de Reciclagem'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: _registros.isEmpty
          ? const Center(
              child: Text('Nenhum registro cadastrado.'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _registros.length,
              itemBuilder: (context, index) {
                final registro = _registros[index];
                return Card(
                  child: ListTile(
                    title: Text(registro.material),
                    subtitle: Text(
                      'Origem: ${registro.origem}\nSetor: ${registro.setor}',
                    ),
                    isThreeLine: true,
                    onTap: () => _abrirFormulario(
                      registro: registro,
                      index: index,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _removerRegistro(index),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
