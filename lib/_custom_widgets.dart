import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

// -------------------------------- BlueButton ---------------------------------
class BlueButton extends StatelessWidget {

  final int height;
  final int width;
  final double padding;
  final VoidCallback onPressed;

  const BlueButton({
    super.key,
    required this.height,
    required this.width,
    required this.padding,
    required this.onPressed
    }
  );

  @override
  Widget build(BuildContext context){
    return Padding(
        padding: EdgeInsets.all(padding),
        child: OutlinedButton(
        style:
          OutlinedButton.styleFrom(
            side: BorderSide(
              width: 2,
              color: Colors.white
            ),
            backgroundColor: Colors.indigo,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
            )
        ),
        onPressed: () => onPressed(),
        child: SizedBox(
          height: 100,
          width: 50,
          child: Center(
            child: Text(
                "+",
                style: TextStyle(
                    fontSize: 60,
                    color: Colors.white
                )
            ),
          ),
        )
    ));
  }
}
// -----------------------------------------------------------------------------