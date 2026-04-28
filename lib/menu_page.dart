import 'package:flutter/material.dart';
import 'lanche.dart';
import 'lanche_card.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {

    final lanches = [
      Lanche(
        nome: "X-Burger",
        descricao: "Carne, queijo, pão",
        preco: 15.0,
        imagem: "images/xbacon.png",
      ),
      Lanche(
        nome: "X-Salada",
        descricao: "Carne, alface, tomate",
        preco: 18.0,
        imagem: "images/image.png",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu de Lanches"),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: lanches.length,
        itemBuilder: (context, index) {
          return LancheCard(lanche: lanches[index]);
        },
      ),

      // 👇 BOTÃO FIXO
      floatingActionButton: SizedBox(
        width: 200,
        height: 50,
        child: ElevatedButton(
          onPressed: () {
            print("Ir para carrinho");
          },
          child: const Text("Ver Pedido"),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}