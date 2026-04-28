import 'package:exercicio_chat/lanche.dart';
import 'package:flutter/material.dart';

class LancheCard extends StatelessWidget {
  final Lanche lanche;
  LancheCard({super.key, required this.lanche});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Row(
        children: [
          Image.asset(
            lanche.imagem,
            width: 100,
            height: 100,
            fit: BoxFit.cover,
            
          ),
          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lanche.nome,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                 Text(lanche.descricao),
                Text("R\$ ${lanche.preco.toStringAsFixed(2)}"),

                const SizedBox(height: 8),

                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${lanche.nome} adicionado")),
                    );
                  },
                  child: const Text("Adicionar"),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
