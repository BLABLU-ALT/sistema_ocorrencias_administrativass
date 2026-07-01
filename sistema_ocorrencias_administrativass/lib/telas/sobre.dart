import 'package:flutter/material.dart';

class Sobre extends StatelessWidget {
  const Sobre({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: barraSuperior(), body: corpo());
  }

  AppBar barraSuperior() {
    return AppBar(title: const Text('Sobre o Sistema'));
  }

  Widget corpo() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titulo('Objetivo'),
            texto(
              'Registrar e controlar ocorrencias internas de setores administrativos da empresa.',
            ),
            const SizedBox(height: 16),
            titulo('Setores atendidos'),
            texto(
              'Engenharia, Custos, Compras, Comercial, Fiscal, PCP e Faturamento.',
            ),
            const SizedBox(height: 16),
            titulo('Armazenamento'),
            texto(
              'Os dados ficam em uma lista em memoria. Nao existe banco de dados, Firebase ou API externa.',
            ),
          ],
        ),
      ),
    );
  }

  Widget titulo(String valor) {
    return Text(
      valor,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  Widget texto(String valor) {
    return Text(valor, style: const TextStyle(fontSize: 16));
  }
}
