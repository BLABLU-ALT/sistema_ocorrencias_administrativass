import 'package:flutter/material.dart';

import '../dados/banco.dart';
import 'editar_ocorrencia.dart';

class DetalhesOcorrencia extends StatefulWidget {
  final int indice;

  const DetalhesOcorrencia({super.key, required this.indice});

  @override
  State<DetalhesOcorrencia> createState() => _DetalhesOcorrenciaState();
}

class _DetalhesOcorrenciaState extends State<DetalhesOcorrencia> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: barraSuperior(), body: corpo());
  }

  AppBar barraSuperior() {
    return AppBar(title: const Text('Detalhes da Ocorrencia'));
  }

  Widget corpo() {
    final ocorrencia = listaOcorrencias[widget.indice];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            texto('Titulo', ocorrencia.titulo),
            texto('Descricao', ocorrencia.descricao),
            texto('Setor', ocorrencia.setor),
            texto('Prioridade', ocorrencia.prioridade),
            texto('Status', ocorrencia.status),
            texto('Responsavel', ocorrencia.responsavel),
            texto('Revisada', ocorrencia.revisada ? 'Sim' : 'Nao'),
            texto('Observacao', ocorrencia.observacao),
            const SizedBox(height: 20),
            botaoEditar(),
            const SizedBox(height: 8),
            botaoExcluir(),
            const SizedBox(height: 8),
            botaoVoltar(),
          ],
        ),
      ),
    );
  }

  Widget texto(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text('$titulo: $valor', style: const TextStyle(fontSize: 18)),
    );
  }

  Widget botaoEditar() {
    return ElevatedButton.icon(
      onPressed: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EditarOcorrencia(indice: widget.indice),
          ),
        );

        setState(() {});
      },
      icon: const Icon(Icons.edit),
      label: const Text('Editar'),
    );
  }

  Widget botaoExcluir() {
    return ElevatedButton.icon(
      onPressed: () {
        listaOcorrencias.removeAt(widget.indice);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Ocorrencia excluida')));

        Navigator.pop(context, true);
      },
      icon: const Icon(Icons.delete),
      label: const Text('Excluir'),
    );
  }

  Widget botaoVoltar() {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.pop(context, true);
      },
      icon: const Icon(Icons.arrow_back),
      label: const Text('Voltar'),
    );
  }
}
