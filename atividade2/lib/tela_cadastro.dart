import 'package:flutter/material.dart';
import 'tela_validacao.dart';

class TelaCadastro extends StatefulWidget {
  @override
  _TelaCadastroState createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {

  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _idadeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String? _sexoSelecionado;
  bool _termosDeUso = false;

  void _validarECadastrar() {
    String nome = _nomeController.text;
    String idadeStr = _idadeController.text;
    String email = _emailController.text;

    String erro = ""; // verificação da entrada de dados do usuário, se nome empty ex: erro = nome vazio

    if (nome.isEmpty) erro = "Nome não Válido";
    else if (idadeStr.isEmpty) erro = "Idade Inválida";
    else if (email.isEmpty || !email.contains("@") || !email.contains(".")) erro = "Email inválido";
    else if (_sexoSelecionado == null) erro = "Selecione o sexo";
    else if (!_termosDeUso) erro = "Aceite os termos de uso";

    try {
      int idade = int.parse(idadeStr); // converte a idade para inteiro
      if (idade < 18) erro = "Você deve ser maior de 18 anos";
    } catch (e) {
      erro = "Idade deve ser em números";
    }

    if (erro.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar( // SnackBar para aparecer rapidamente pro usuário na parte inferior
        SnackBar(content: Text(erro), backgroundColor: Colors.red),
      );
    } else {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TelaValidacao(
            nome: nome,
            idade: idadeStr,
            email: email,
            sexo: _sexoSelecionado!,
            termos: _termosDeUso,
          ),
        ),
      );
    }
  }

  InputDecoration _inputStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(title: Text("Cadastro de Usuário"), backgroundColor: Colors.lightBlueAccent),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Preencha os campos abaixo",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),


              TextField(
                controller: _nomeController,
                decoration: _inputStyle("Nome"),
                textInputAction: TextInputAction.next,
              ),
              SizedBox(height: 15),

              TextField(
                controller: _idadeController,
                decoration: _inputStyle("Idade"),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
              ),
              SizedBox(height: 15),

              TextField(
                controller: _emailController,
                decoration: _inputStyle("E-mail"),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
              ),
              SizedBox(height: 15),


              DropdownButtonFormField<String>(
                decoration: _inputStyle("Selecione seu Sexo"),
                value: _sexoSelecionado,
                items: ["Masculino", "Feminino", "Outro"].map((String value) {
                  return DropdownMenuItem<String>(value: value, child: Text(value));
                }).toList(),
                onChanged: (novoValor) => setState(() => _sexoSelecionado = novoValor),
              ),

              CheckboxListTile(
                title: Text("Aceito os termos de uso"),
                value: _termosDeUso,
                onChanged: (bool? value) => setState(() => _termosDeUso = value!),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _validarECadastrar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text("Cadastrar", style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}