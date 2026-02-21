import 'package:flutter/material.dart';

class Maqueta extends StatefulWidget {
  const Maqueta({super.key});

  @override
  State<Maqueta> createState() => _MaquetaState();
}

class _MaquetaState extends State<Maqueta> {
  Color colorfondo = Color.fromARGB(255, 21, 29, 40);
  Color colorAzulLetra = Color.fromARGB(255, 15, 115, 255);
  Color colorAzulClaroLetra = Color.fromARGB(255, 171, 184, 201);
  Color colorFondoCajaTexto = Color.fromARGB(255, 34, 46, 63);
  Color colorletraCajaTexto = Color.fromARGB(255, 105, 124, 151);
  Color colorletraCajaTextoF = Color.fromARGB(255, 255, 255, 255);

  final  double radiobordetexto = 12;

  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


  TextField cajaTexto(TextEditingController controller, String hintText, bool obscureText, Widget icon)
  {
    return TextField(
            style:TextStyle(
              backgroundColor: Color.fromARGB(255, 34, 46, 63),
              color: colorletraCajaTextoF,
            ),
            controller: controller,
            obscureText: obscureText,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: colorletraCajaTexto),
              prefixIcon: IconButton(onPressed: () {}, icon: icon),              
              border: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(12)),
                                          borderSide: BorderSide(color: colorFondoCajaTexto, width: 0.0),
              ),
              focusedBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(12)),
                                          borderSide: BorderSide(color: colorAzulLetra, width: 0.0),
              ),
              enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(12)),
                                          borderSide: BorderSide(color: colorFondoCajaTexto, width: 0.0),
              ),
              fillColor: colorFondoCajaTexto,
              filled: true
            ),
          );
    }



  @override  
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorfondo,
            appBar: AppBar(
              backgroundColor: colorfondo,
              title: const Text('BlueSky Social'),
              centerTitle: true,
            ),
            body: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max ,
              crossAxisAlignment: CrossAxisAlignment.center,
              textDirection: TextDirection.ltr,
              verticalDirection: VerticalDirection.down,
              spacing: 0,
              children: [
                Flexible(
                  fit: FlexFit.loose,
                  child: Container(
                    color: colorfondo,
                    height: double.infinity,
                    width: double.infinity,
                    child: Center(
                      child: Padding(
                        padding:EdgeInsetsGeometry.only(top: 0,left: 18, right: 0, bottom: 0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Iniciar sesión',
                            style: TextStyle(fontSize: 32, color: colorAzulLetra, fontWeight: FontWeight.w900)),
                            Text('Ingresa tu nombre de usuario y contraseña de aplicacion',
                            style: TextStyle(fontSize: 14, color: colorAzulClaroLetra, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      )
                    ))),                
                Container(
                  margin: const EdgeInsets.only(right: 200),
                  color: colorfondo,
                  height: double.infinity,
                  width: 500,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,                        
                        children: [
                          Text('Cuenta',
                          style: TextStyle(fontSize: 14, color: Colors.white)
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: cajaTexto(_userController, 'Nombre de usuario o direccion de correo electrónico', false,  Icon(Icons.alternate_email) )
                          ), 
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: cajaTexto(_passwordController, 'Contraseña', true ,  Icon(Icons.lock))
                          ),                                             
                            /* boton de iniciar sesion */
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding:EdgeInsetsGeometry.only(top: 8,left: 0, right: 0, bottom: 0),
                                  child: TextButton(
                                        style: ButtonStyle(
                                          padding: WidgetStateProperty.all<EdgeInsets>(EdgeInsets.all(15)),
                                          foregroundColor: WidgetStateProperty.all<Color>(Color.fromARGB(255, 255, 255, 255)),
                                          backgroundColor: WidgetStateProperty.all<Color>(Color.fromARGB(255, 34, 46, 63)),
                                          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                            RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(18.0),
                                              side: BorderSide(color: Color.fromARGB(255, 34, 46, 63)),
                                            )
                                          )
                                        ),
                                        onPressed: () {},
                                        child: Text(
                                          "Volver",
                                          style: TextStyle(fontSize: 14)
                                        )
                                      ),
                                ),
                                Container(
                                  //padding: EdgeInsetsGeometry.only(top: 0,left: 40, right: 0, bottom: 0),
                                  width: 300,
                                  ),
                                Padding(
                                  padding:EdgeInsetsGeometry.only(top: 8,left: 0, right: 0, bottom: 0),
                                  child: TextButton(
                                        style: ButtonStyle(
                                          padding: WidgetStateProperty.all<EdgeInsets>(EdgeInsets.all(15)),
                                          foregroundColor: WidgetStateProperty.all<Color>(Color.fromARGB(255, 255, 255, 255)),
                                          backgroundColor: WidgetStateProperty.all<Color>(colorAzulLetra),
                                          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                            RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(18.0),
                                              side: BorderSide(color: colorAzulLetra),
                                            )
                                          )
                                        ),
                                        onPressed: () {},
                                        child: Text(
                                          "Iniciar sesión",
                                          style: TextStyle(fontSize: 14)
                                        )
                                      ),
                                ),                                    
                              ],
                            )

                        ],
                      ))),
              ],
            )
          );
  }
}