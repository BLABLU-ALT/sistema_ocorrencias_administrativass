import 'package:flutter/material.dart';

import 'menu.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final formKey = GlobalKey<FormState>();
  final usuarioController = TextEditingController();
  final senhaController = TextEditingController();

  @override
  void dispose() {
    usuarioController.dispose();
    senhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: barraSuperior(), body: corpo());
  }

  AppBar barraSuperior() {
    return AppBar(title: const Text('Login'));
  }

  Widget corpo() {
    return SingleChildScrollView(
      child: Padding(padding: const EdgeInsets.all(20), child: formulario()),
    );
  }

  Widget formulario() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          const Icon(Icons.business, size: 80, color: Colors.blue),
          const SizedBox(height: 20),
          const Text(
            'Sistema de Ocorrencias Administrativas',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            'Controle simples de registros internos da empresa.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          campoTexto(usuarioController, 'Usuario', Icons.person, false),
          const SizedBox(height: 12),
          campoTexto(senhaController, 'Senha', Icons.lock, true),
          const SizedBox(height: 20),
          botaoEntrar(),
        ],
      ),
    );
  }

  Widget campoTexto(
    TextEditingController controller,
    String texto,
    IconData icone,
    bool senha,
  ) {
    return TextFormField(
      controller: controller,
      obscureText: senha,
      decoration: InputDecoration(
        labelText: texto,
        icon: Icon(icone),
        border: const OutlineInputBorder(),
      ),
      validator: (valor) {
        if (valor == null || valor.trim().isEmpty) {
          return 'Campo obrigatorio';
        }
        return null;
      },
    );
  }

  Widget botaoEntrar() {
    return ElevatedButton(
      onPressed: () {
        if (formKey.currentState!.validate()) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Menu()),
          );
        }
      },
      child: const Text('Entrar'),
    );
  }
}
