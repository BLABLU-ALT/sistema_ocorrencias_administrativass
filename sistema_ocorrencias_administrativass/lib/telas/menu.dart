import 'package:flutter/material.dart';

import 'cadastro_ocorrencia.dart';
import 'lista_ocorrencias.dart';
import 'sobre.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barraSuperior(),
      body: corpo(context),
      bottomNavigationBar: rodape(),
    );
  }

  AppBar barraSuperior() {
    return AppBar(title: const Text('Menu Principal'));
  }

  Widget corpo(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          botaoMenu(
            context,
            'Cadastrar ocorrencia',
            Icons.add,
            const CadastroOcorrencia(),
          ),
          const SizedBox(height: 15),
          botaoMenu(
            context,
            'Listar ocorrencias',
            Icons.list,
            const ListaOcorrencias(),
          ),
          const SizedBox(height: 15),
          botaoMenu(context, 'Sobre o sistema', Icons.info, const Sobre()),
          const SizedBox(height: 15),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.exit_to_app),
            label: const Text('Sair'),
          ),
        ],
      ),
    );
  }

  Widget botaoMenu(
    BuildContext context,
    String texto,
    IconData icone,
    Widget tela,
  ) {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => tela));
      },
      icon: Icon(icone),
      label: Text(texto),
    );
  }

  Widget rodape() {
    return BottomAppBar(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          'Sistema de controle interno',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey.shade700),
        ),
      ),
    );
  }
}
