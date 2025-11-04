import 'package:flutter/material.dart';
import 'package:teste2/login.dart';

class PegaDados extends StatefulWidget {
  TextEditingController valorController = TextEditingController();
  TextEditingController nomeController = TextEditingController();
  TextEditingController instituicaoController = TextEditingController();

  @override
  State<PegaDados> createState() => _PegaDadosState();
}

class _PegaDadosState extends State<PegaDados> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(hintText: "Valor"),
                controller: widget.valorController,
              ),
              TextField(
                decoration: InputDecoration(hintText: "Nome"),
                controller: widget.nomeController,
              ),
              TextField(
                decoration: InputDecoration(hintText: "Instiuicao"),
                controller: widget.instituicaoController,
              ),
              SizedBox(
                height: 15,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => Login(
                        widget.valorController.text,
                        widget.nomeController.text,
                        widget.instituicaoController,
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(12),
                  color: Colors.green,
                  child: Text("Avançar"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
