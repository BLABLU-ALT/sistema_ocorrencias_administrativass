import 'package:flutter/material.dart';

import '../dados/banco.dart';
import '../modelo/ocorrencia.dart';

class CadastroOcorrencia extends StatefulWidget {
  const CadastroOcorrencia({super.key});

  @override
  State<CadastroOcorrencia> createState() => _CadastroOcorrenciaState();
}

class _CadastroOcorrenciaState extends State<CadastroOcorrencia> {
  final formKey = GlobalKey<FormState>();
  final tituloController = TextEditingController();
  final descricaoController = TextEditingController();
  final responsavelController = TextEditingController();

  String setorSelecionado = setores.first;
  String prioridadeSelecionada = prioridades.first;
  String statusSelecionado = statusOcorrencia.first;
  bool revisada = false;

  @override
  void dispose() {
    tituloController.dispose();
    descricaoController.dispose();
    responsavelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: barraSuperior(), body: corpo());
  }

  AppBar barraSuperior() {
    return AppBar(title: const Text('Cadastro de Ocorrencia'));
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          campoTexto(tituloController, 'Titulo', Icons.title, 1),
          const SizedBox(height: 12),
          campoTexto(descricaoController, 'Descricao', Icons.description, 3),
          const SizedBox(height: 12),
          campoTexto(responsavelController, 'Responsavel', Icons.person, 1),
          const SizedBox(height: 15),
          campoSetor(),
          const SizedBox(height: 12),
          campoStatus(),
          const SizedBox(height: 15),
          const Text(
            'Prioridade',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          grupoPrioridade(),
          campoCheckBox(),
          const SizedBox(height: 20),
          botaoCadastrar(),
        ],
      ),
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

  Widget campoSetor() {
    return DropdownButtonFormField<String>(
      initialValue: setorSelecionado,
      decoration: const InputDecoration(
        labelText: 'Setor',
        icon: Icon(Icons.apartment),
        border: OutlineInputBorder(),
      ),
      items: setores.map((setor) {
        return DropdownMenuItem<String>(value: setor, child: Text(setor));
      }).toList(),
      onChanged: (valor) {
        setState(() {
          setorSelecionado = valor!;
        });
      },
    );
  }

  Widget campoStatus() {
    return DropdownButtonFormField<String>(
      initialValue: statusSelecionado,
      decoration: const InputDecoration(
        labelText: 'Status',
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
      title: const Text('Confirmo que revisei os dados'),
      value: revisada,
      onChanged: (valor) {
        setState(() {
          revisada = valor!;
        });
      },
    );
  }

  Widget botaoCadastrar() {
    return ElevatedButton(
      onPressed: () {
        if (formKey.currentState!.validate()) {
          if (revisada) {
            Ocorrencia novaOcorrencia = Ocorrencia(
              titulo: tituloController.text,
              descricao: descricaoController.text,
              setor: setorSelecionado,
              prioridade: prioridadeSelecionada,
              status: statusSelecionado,
              responsavel: responsavelController.text,
              revisada: revisada,
              observacao: 'Cadastro inicial',
            );

            setState(() {
              listaOcorrencias.add(novaOcorrencia);
            });

            Navigator.pop(context, true);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Confirme a revisao dos dados')),
            );
          }
        }
      },
      child: const Text('Cadastrar'),
    );
  }
}
