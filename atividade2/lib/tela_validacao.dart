import 'package:flutter/material.dart';

class TelaValidacao extends StatelessWidget {
  final String nome, idade, email, sexo;
  final bool termos;

  TelaValidacao({
    required this.nome,
    required this.idade,
    required this.email,
    required this.sexo,
    required this.termos,
  }); // verifica existência dos dados

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Confirmação")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _infoTile("Nome", nome),
            _infoTile("Idade", idade),
            _infoTile("Email", email),
            _infoTile("Sexo", sexo),
            _infoTile("Termos aceitos", termos ? "Sim" : "Não"),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Editar"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Voltar"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String label, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text("$label: $valor", style: TextStyle(fontSize: 18)),
    );
  }
}