import 'package:flutter/material.dart';
import 'registro.dart';

class FormularioPage extends StatefulWidget {
  final Registro? registro;

  const FormularioPage({super.key, this.registro});

  @override
  State<FormularioPage> createState() => _FormularioPageState();
}

class _FormularioPageState extends State<FormularioPage> {
  final _formKey = GlobalKey<FormState>();
  final _materialController = TextEditingController();
  final _origemController = TextEditingController();
  final _setorController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.registro != null) {
      _materialController.text = widget.registro!.material;
      _origemController.text = widget.registro!.origem;
      _setorController.text = widget.registro!.setor;
    }
  }

  @override
  void dispose() {
    _materialController.dispose();
    _origemController.dispose();
    _setorController.dispose();
    super.dispose();
  }

  void _salvar() {
    if (_formKey.currentState!.validate()) {
      final registro = Registro(
        material: _materialController.text.trim(),
        origem: _origemController.text.trim(),
        setor: _setorController.text.trim(),
      );
      Navigator.pop(context, registro);
    }
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.registro != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(editando ? 'Editar Registro' : 'Novo Registro'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _materialController,
                decoration: const InputDecoration(
                  labelText: 'Material',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Informe o material';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _origemController,
                decoration: const InputDecoration(
                  labelText: 'Origem',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Informe a origem';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _setorController,
                decoration: const InputDecoration(
                  labelText: 'Setor',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Informe o setor';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _salvar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Salvar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
