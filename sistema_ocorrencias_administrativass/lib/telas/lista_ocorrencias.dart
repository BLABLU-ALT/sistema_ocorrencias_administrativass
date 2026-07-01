import 'package:flutter/material.dart';

import '../dados/banco.dart';
import 'cadastro_ocorrencia.dart';
import 'detalhes_ocorrencia.dart';

class ListaOcorrencias extends StatefulWidget {
  const ListaOcorrencias({super.key});

  @override
  State<ListaOcorrencias> createState() => _ListaOcorrenciasState();
}

class _ListaOcorrenciasState extends State<ListaOcorrencias> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barraSuperior(),
      body: corpo(),
      floatingActionButton: botaoFlutuante(),
    );
  }

  AppBar barraSuperior() {
    return AppBar(title: const Text('Lista de Ocorrencias'));
  }

  Widget corpo() {
    if (listaOcorrencias.isEmpty) {
      return const Center(child: Text('Nenhuma ocorrencia cadastrada'));
    }

    return ListView.builder(
      itemCount: listaOcorrencias.length,
      itemBuilder: (context, indice) {
        return itemLista(indice);
      },
    );
  }

  Widget itemLista(int indice) {
    final ocorrencia = listaOcorrencias[indice];

    return Card(
      child: ListTile(
        title: Text(ocorrencia.titulo),
        subtitle: Text('${ocorrencia.setor} - ${ocorrencia.status}'),
        trailing: const Icon(Icons.arrow_forward),
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetalhesOcorrencia(indice: indice),
            ),
          );

          setState(() {});
        },
      ),
    );
  }

  Widget botaoFlutuante() {
    return FloatingActionButton(
      onPressed: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CadastroOcorrencia()),
        );

        setState(() {});
      },
      child: const Icon(Icons.add),
    );
  }
}
