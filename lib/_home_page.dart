import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import '_custom_widgets.dart';
import 'methods.dart';
import 'dart:io';

// ------------------------- DECLARAÇÃO HOMEPAGE -------------------------------
class MyHomePage extends StatefulWidget{
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// ---------------------------- STATE HOMEPAGE ---------------------------------
class _MyHomePageState extends State<MyHomePage> {
  Storage storage = Storage();
  String text = "Nada";

  Future<void> atualizarArquivo() async {
    await storage.writeData("Olá do arquivo");
    final conteudo = await storage.readData();
    setState(() {
      text = conteudo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome to Pulsatrix"),
      ),
      body: SizedBox.expand(
        child:
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.indigo,
                  Colors.blue
                ]
              ),
            ),
            child:
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(padding: EdgeInsets.all(10), child: Text(text, style: TextStyle(color: Colors.white),)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        BlueButton(
                          height: 100,
                          width: 50,
                          padding: 20,
                          onPressed: atualizarArquivo
                        )
                      ]
                    )
                  ],
                ),
            ),
        ),
    );
  }
}