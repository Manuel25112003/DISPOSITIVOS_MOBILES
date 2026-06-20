import 'package:flutter/material.dart';

void main() {
  runApp(const MiAplicacion());
}

// ======================================================
// CLASE PRINCIPAL
// ======================================================
class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    //MaterialApp es el widget principal
    return MaterialApp(
      //ocultar la etiqueta DEBUG
      debugShowCheckedModeBanner: false,

      //titulo de la app
      title: "Formulario de Registro",

      //pantalla principal
      home: const FormularioRegistro(),
    );
  }
}

// ======================================================
// StatefulWidget
// ======================================================

//StatefulWidget se usa cuando existirán cambios
class FormularioRegistro extends StatefulWidget {
  const FormularioRegistro({super.key});

  //createState crea el objeto estado
  @override
  State<FormularioRegistro> createState() => _FormularioRegistroEstado();
}

// ======================================================
// CLASE ESTADO
// ======================================================

//esta clase manejará:
//variables
//listas
//controladores
//actualización de pantalla
class _FormularioRegistroEstado extends State<FormularioRegistro> {
  // ======================================================
  // CONTROLADORES
  // ======================================================

  //capturan lo que el usuario escribe
  TextEditingController controladorNombre = TextEditingController();

  TextEditingController controladorCorreo = TextEditingController();

  TextEditingController controladorTelefono = TextEditingController();
  //***** Controlador para busqueda A
  TextEditingController controladorBuscar = TextEditingController();

  // ======================================================
  // LISTA DE ESTUDIANTES
  // ======================================================

  //aqui guardaremos todos los registros
  List<Map<String, String>> listaEstudiantes = [];

  /*********posicion del estudiante encontrado - actualizar A************/
  int indiceEncontrado = -1;
  // ======================================================
  // VARIABLE BOOLEAN
  // ======================================================

  //false = lista oculta
  //true = lista visible
  bool mostrarLista = false;

  // ======================================================
  // METODO GUARDAR REGISTRO
  // ======================================================

  void guardarRegistro() {
    // ======================================================
    // MAP ESTUDIANTE
    // ======================================================

    //guardamos los datos en un Map
    Map<String, String> estudiante = {
      "nombre": controladorNombre.text,

      "correo": controladorCorreo.text,

      "telefono": controladorTelefono.text,
    };

    // ======================================================
    // setState
    // ======================================================

    //notifica a Flutter que hubo cambios
    setState(() {
      //agregar estudiante a la lista
      listaEstudiantes.add(estudiante);
    });

    //mostrar en consola
    print(listaEstudiantes);

    // ======================================================
    // LIMPIAR CAJAS
    // ======================================================

    controladorNombre.clear();

    controladorCorreo.clear();

    controladorTelefono.clear();
  }

  /*****metodo Buscar Estudiante******/
  /***********************************/
  
  void buscarEstudiante() {
    //recorrer la lista de estudiantes
    for (var estudiante in listaEstudiantes) {
      //comparar el estudiante buscado
      if (estudiante["nombre"]!.toLowerCase() ==
          controladorBuscar.text.toLowerCase()) {
        //*********asignamos el index del estudiante encontrado-actualizar - B**********/
        indiceEncontrado = listaEstudiantes.indexOf(estudiante);

        //mostrar los datos en las cajas //nombre, correo, telefono
        //setState le dice a flutter que existen cambios
        setState(() {
          controladorNombre.text = estudiante["nombre"]!;
          controladorCorreo.text = estudiante["correo"]!;
          controladorTelefono.text = estudiante["telefono"]!;
        });
        return;
      }
    }
    //si no encuentra al estudiante
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Estudiante no encontrado")));
  }

  //****************metodo actualizar estudiante  - C ********/
  void actualizarEstudiante() {
    //verificar si existe el estudiante
    if (indiceEncontrado == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Primero Busque estudiante existente")),
      );
      return;
    }
    setState(() {
      listaEstudiantes[indiceEncontrado] = {
        "nombre": controladorNombre.text,
        "correo": controladorCorreo.text,
        "telefono": controladorTelefono.text,
      };
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Registro Actualizada")));
  }
  //para eliminar estudiante
  void eliminarEstudiante() {
    if (indiceEncontrado == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Primero busque un estudiante"),
        ),
      );
      return;
    }

    setState(() {
      listaEstudiantes.removeAt(indiceEncontrado);

      controladorNombre.clear();
      controladorCorreo.clear();
      controladorTelefono.clear();
      controladorBuscar.clear();

      indiceEncontrado = -1;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Estudiante eliminado correctamente"),
      ),
    );
  }
  /********************************** */
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ======================================================
      // APPBAR
      // ======================================================
      appBar: AppBar(
        title: const Text(
          "Registro de Estudiantes",

          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Arial',
          ),
        ),

        centerTitle: true,

        backgroundColor: Colors.blue,
      ),

      // ======================================================
      // COLOR DE FONDO
      // ======================================================
      backgroundColor: Colors.grey,

      // ======================================================
      // BODY
      // ======================================================
      body: Padding(
        padding: const EdgeInsets.only(top: 20),

        child: Center(
          child: Container(
            width: 350,

            // ======================================================
            // ESTILOS DEL CONTAINER
            // ======================================================
            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(15),

              boxShadow: const [BoxShadow(blurRadius: 10, color: Colors.black)],
            ),

            child: Padding(
              padding: const EdgeInsets.all(10),

              // ======================================================
              // COLUMN
              // ======================================================
              child: Column(
                children: [
                  // ======================================================
                  // TITULO
                  // ======================================================
                  const Text(
                    "Formulario de Registro",

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Courier',
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /**********CAJA BUSCAR***********/
                  Row(
                    children: [
                      //campo de busqueda
                      Expanded(
                        child: TextField(
                          controller: controladorBuscar,
                          decoration: InputDecoration(
                            labelText: "Buscar Estudiante",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            prefixIcon: const Icon(Icons.search),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      //boton buscar
                      ElevatedButton(
                        onPressed: buscarEstudiante,
                        style: ElevatedButton.styleFrom(
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(15),
                        ),
                        child: const Icon(Icons.person_search),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  /*******************************/

                  // ======================================================
                  // TEXTFIELD NOMBRE
                  // ======================================================
                  TextField(
                    //conectamos controlador
                    controller: controladorNombre,

                    decoration: InputDecoration(
                      labelText: "Ingrese su nombre",

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),

                      prefixIcon: const Icon(Icons.person),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ======================================================
                  // TEXTFIELD CORREO
                  // ======================================================
                  TextField(
                    controller: controladorCorreo,

                    decoration: InputDecoration(
                      labelText: "Ingrese su correo",

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),

                      prefixIcon: const Icon(Icons.email),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ======================================================
                  // TEXTFIELD TELEFONO
                  // ======================================================
                  TextField(
                    controller: controladorTelefono,

                    decoration: InputDecoration(
                      labelText: "Ingrese su teléfono",

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),

                      prefixIcon: const Icon(Icons.phone),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ======================================================
                  // BOTON GUARDAR
                  // ======================================================
                  ElevatedButton(
                    //ejecuta guardarRegistro
                    onPressed: guardarRegistro,

                    child: const Text(
                      "Guardar Registro",

                      style: TextStyle(fontSize: 18, fontFamily: 'Verdana'),
                    ),
                  ),

                  const SizedBox(height: 15),

                  /***********boton actualizar*** D *************/
                  ElevatedButton(
                    onPressed: actualizarEstudiante,
                    child: const Text(
                      "Actualizar Estudiante",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  // ======================================================
                  // TOTAL REGISTROS
                  // ======================================================
                  Text(
                    "Total Registros : ${listaEstudiantes.length}",

                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  //************ NUEVO TITULO LISTA
                  // ======================================================
                  const Text(
                    "Lista de Estudiantes",

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // IF PARA MOSTRAR U OCULTAR LISTA
                  // ======================================================

                  //solo muestra la lista
                  //si mostrarLista es true
                  if (mostrarLista)
                    //Expanded permite que ListView
                    //ocupe el espacio restante
                    Expanded(
                      // LISTVIEW.BUILDER
                      // ======================================================

                      //crea elementos dinámicamente
                      child: ListView.builder(
                        //cantidad de elementos
                        itemCount: listaEstudiantes.length,

                        //construye cada elemento
                        itemBuilder: (context, index) {
                          // ======================================================
                          // OBTENER ESTUDIANTE
                          // ======================================================

                          //obtenemos el estudiante
                          //segun su posicion
                          Map<String, String> estudiante =
                              listaEstudiantes[index];

                          // ======================================================
                          // CARD
                          // ======================================================

                          return Card(
                            elevation: 5,

                            margin: const EdgeInsets.symmetric(vertical: 5),

                            // LISTTILE
                            // ======================================================
                            child: ListTile(
                              //icono izquierdo
                              leading: const Icon(
                                Icons.person,
                                color: Colors.blue,
                              ),

                              //nombre estudiante
                              title: Text(estudiante["nombre"]!),

                              //correo y telefono
                              subtitle: Text(
                                "Correo: ${estudiante["correo"]}\n"
                                "Telefono: ${estudiante["telefono"]}",
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),

      ///****************** BOTON FLOTANTE****************/
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: "listar",
            child: const Icon(Icons.list),
            onPressed: () {
              setState(() {
                mostrarLista = !mostrarLista;
              });
            },
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "actualizar",
            backgroundColor: Colors.orange,
            child: const Icon(Icons.edit),
            onPressed: actualizarEstudiante,
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "eliminar",
            backgroundColor: Colors.red,
            child: const Icon(Icons.delete),
            onPressed: eliminarEstudiante,
          ),
        ],
      ),
    );
  }
}