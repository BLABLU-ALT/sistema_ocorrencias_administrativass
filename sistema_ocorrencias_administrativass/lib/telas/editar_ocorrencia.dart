import 'package:flutter/material.dart';

import '../dados/banco.dart';

class EditarOcorrencia extends StatefulWidget {
  final int indice;

  const EditarOcorrencia({super.key, required this.indice});

  @override
  State<EditarOcorrencia> createState() => _EditarOcorrenciaState();
}

class _EditarOcorrenciaState extends State<EditarOcorrencia> {
  final formKey = GlobalKey<FormState>();
  final responsavelController = TextEditingController();
  final observacaoController = TextEditingController();

  String prioridadeSelecionada = prioridades.first;
  String statusSelecionado = statusOcorrencia.first;
  bool revisada = false;

  @override
  void initState() {
    super.initState();

    final ocorrencia = listaOcorrencias[widget.indice];
    responsavelController.text = ocorrencia.responsavel;
    observacaoController.text = ocorrencia.observacao;
    prioridadeSelecionada = ocorrencia.prioridade;
    statusSelecionado = ocorrencia.status;
    revisada = ocorrencia.revisada;
  }

  @override
  void dispose() {
    responsavelController.dispose();
    observacaoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: barraSuperior(), body: corpo());
  }

  AppBar barraSuperior() {
    return AppBar(title: const Text('Atualizar Ocorrencia'));
  }

  Widget corpo() {
    final ocorrencia = listaOcorrencias[widget.indice];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              tituloTela('Dados da ocorrencia'),
              textoFixo('Titulo', ocorrencia.titulo),
              textoFixo('Setor', ocorrencia.setor),
              textoFixo('Descricao', ocorrencia.descricao),
              const SizedBox(height: 20),
              tituloTela('Atualizacao'),
              campoTexto(responsavelController, 'Responsavel', Icons.person, 1),
              const SizedBox(height: 12),
              campoTexto(
                observacaoController,
                'Observacao da atualizacao',
                Icons.edit_note,
                3,
              ),
              const SizedBox(height: 15),
              campoStatus(),
              const SizedBox(height: 15),
              const Text(
                'Prioridade',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              grupoPrioridade(),
              campoCheckBox(),
              const SizedBox(height: 20),
              botaoSalvar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget tituloTela(String texto) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        texto,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget textoFixo(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text('$titulo: $valor', style: const TextStyle(fontSize: 16)),
    );
  }

  Widget campoTexto(
    TextEditingController controller,
    String texto,
    IconData icone,
    int linhas,
  ) {
    return TextFormField(
      controller: controller,
      maxLines: linhas,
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

  Widget campoStatus() {
    return DropdownButtonFormField<String>(
      initialValue: statusSelecionado,
      decoration: const InputDecoration(
        labelText: 'Novo status',
        icon: Icon(Icons.info),
        border: OutlineInputBorder(),
      ),
      items: statusOcorrencia.map((status) {
        return DropdownMenuItem<String>(value: status, child: Text(status));
      }).toList(),
      onChanged: (valor) {
        setState(() {
          statusSelecionado = valor!;
        });
      },
    );
  }

  Widget grupoPrioridade() {
    return RadioGroup<String>(
      groupValue: prioridadeSelecionada,
      onChanged: (valor) {
        setState(() {
          prioridadeSelecionada = valor!;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          campoRadio('Baixa'),
          campoRadio('Media'),
          campoRadio('Alta'),
        ],
      ),
    );
  }

  Widget campoRadio(String texto) {
    return RadioListTile<String>(
      title: Text(texto),
      value: texto,
    );
  }

  Widget campoCheckBox() {
    return CheckboxListTile(
      title: const Text('Confirmo a atualizacao da ocorrencia'),
      value: revisada,
      onChanged: (valor) {
        setState(() {
          revisada = valor!;
        });
      },
    );
  }

  Widget botaoSalvar() {
    return ElevatedButton.icon(
      onPressed: () {
        if (formKey.currentState!.validate()) {
          if (revisada) {
            listaOcorrencias[widget.indice].responsavel =
                responsavelController.text;
            listaOcorrencias[widget.indice].status = statusSelecionado;
            listaOcorrencias[widget.indice].prioridade = prioridadeSelecionada;
            listaOcorrencias[widget.indice].revisada = revisada;
            listaOcorrencias[widget.indice].observacao =
                observacaoController.text;

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Ocorrencia atualizada')),
            );

            Navigator.pop(context, true);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Confirme a atualizacao')),
            );
          }
        }
      },
      icon: const Icon(Icons.save),
      label: const Text('Salvar atualizacao'),
    );
  }
}
