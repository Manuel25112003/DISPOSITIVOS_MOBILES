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
      title: "Clinica Salud Integral",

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
  TextEditingController controladorCodigoP = TextEditingController();

  TextEditingController controladorNombre = TextEditingController();

  TextEditingController controladorEdad = TextEditingController();

  TextEditingController controladorTelefono = TextEditingController();
  //***** Controlador para busqueda A
  TextEditingController controladorBuscar = TextEditingController();

  // ======================================================
  // LISTA DE PACIENTES
  // ======================================================

  //aqui guardaremos todos los registros
  List<Map<String, String>> listaPacientes = [];

  /*********posicion del paciente encontrado - actualizar A************/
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
    // MAP PACIENTE
    // ======================================================

    //guardamos los datos en un Map
    Map<String, String> paciente = {
      "codigo": controladorCodigoP.text,
      "nombre": controladorNombre.text,
      "edad": controladorEdad.text,
      "telefono": controladorTelefono.text,
    };

    // ======================================================
    // setState
    // ======================================================

    //notifica a Flutter que hubo cambios
    setState(() {
      //agregar paciente a la lista
      listaPacientes.add(paciente);
    });

    //mostrar en consola
    print(listaPacientes);

    // ======================================================
    // LIMPIAR CAJAS
    // ======================================================

    controladorCodigoP.clear();

    controladorNombre.clear();

    controladorEdad.clear();

    controladorTelefono.clear();
  }

  /*****metodo Buscar Paciente******/
  /***********************************/
  void buscarPaciente() {
    //recorrer la lista de pacientes
    for (var paciente in listaPacientes) {
      //comparar el paciente buscado
      if (paciente["codigo"]!.toLowerCase() ==
          controladorBuscar.text.toLowerCase()) {
        //*********asignamos el index del paciente encontrado-actualizar - B**********/
        indiceEncontrado = listaPacientes.indexOf(paciente);

        //mostrar los datos en las cajas //nombre, edad, telefono
        //setState le dice a flutter que existen cambios
        setState(() {
          controladorCodigoP.text = paciente["codigo"]!;
          controladorNombre.text = paciente["nombre"]!;
          controladorEdad.text = paciente["edad"]!;
          controladorTelefono.text = paciente["telefono"]!;
        });
        return;
      }
    }
    //si no encuentra al paciente
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Paciente no encontrado")));
  }

  //****************metodo actualizar paciente  - C ********/
  void actualizarPaciente() {
    //verificar si existe el paciente
    if (indiceEncontrado == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Primero busque paciente existente")),
      );
      return;
    }
    setState(() {
      listaPacientes[indiceEncontrado] = {
        "nombre": controladorNombre.text,
        "edad": controladorEdad.text,
        "telefono": controladorTelefono.text,
      };
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Registro Actualizado")));
  }

  //****************metodo eliminar paciente  - C ********/
  void eliminarPaciente() {
    if (indiceEncontrado == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Primero busque un paciente existente")),
      );
      return;
    }
    setState(() {
      listaPacientes.removeAt(indiceEncontrado);
      indiceEncontrado = -1;
    });
    // limpiar cajas
    controladorNombre.clear();
    controladorEdad.clear();
    controladorTelefono.clear();
    controladorBuscar.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Paciente eliminado")));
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
          "Registro de Pacientes",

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
                            labelText: "Buscar Paciente",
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
                        onPressed: buscarPaciente,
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
                  // TEXTFIELD CODIGO
                  // ======================================================
                  TextField(
                    //conectamos controlador
                    controller: controladorCodigoP,

                    decoration: InputDecoration(
                      labelText: "Ingrese su código",

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),

                      prefixIcon: const Icon(Icons.badge),
                    ),
                  ),

                  const SizedBox(height: 10),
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
                  // TEXTFIELD EDAD
                  // ======================================================
                  TextField(
                    controller: controladorEdad,

                    decoration: InputDecoration(
                      labelText: "Ingrese su edad",

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),

                      prefixIcon: const Icon(Icons.cake),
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
                    onPressed: actualizarPaciente,
                    child: const Text(
                      "Actualizar Paciente",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),

                  /***********boton eliminar*** D *************/
                  ElevatedButton(
                    onPressed: eliminarPaciente,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      "Eliminar Paciente",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),

                  // ======================================================
                  // TOTAL REGISTROS
                  // ======================================================
                  Text(
                    "Total Registros : ${listaPacientes.length}",

                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  //************ NUEVO TITULO LISTA
                  // ======================================================
                  const Text(
                    "Lista de Pacientes",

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
                        itemCount: listaPacientes.length,

                        //construye cada elemento
                        itemBuilder: (context, index) {
                          // ======================================================
                          // OBTENER PACIENTE
                          // ======================================================

                          //obtenemos el paciente actual de la lista
                          //segun su posicion
                          Map<String, String> paciente =
                              listaPacientes[index];

                          // ======================================================
                          // CARD
                          // ======================================================

                          return Card(
                            elevation: 5,

                            margin: const EdgeInsets.symmetric(vertical: 5),

                            // LISTTILE
                            // ======================================================
                            child: ListTile(
                              leading: const Icon(
                                Icons.person,
                                color: Colors.blue,
                              ),
                              title: Text(paciente["codigo"]!),
                              subtitle: Text(
                                "Nombre: ${paciente["nombre"]}\n"
                                "Edad: ${paciente["edad"]}\n"
                                "Telefono: ${paciente["telefono"]}",
                              ),

                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  setState(() {
                                    listaPacientes.removeAt(index);
                                    // si el eliminado era el que estaba seleccionado, resetear
                                    if (indiceEncontrado == index) {
                                      indiceEncontrado = -1;
                                      controladorCodigoP.clear();
                                      controladorNombre.clear();
                                      controladorEdad.clear();
                                      controladorTelefono.clear();
                                      controladorBuscar.clear();
                                    }
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Paciente eliminado"),
                                    ),
                                  );
                                },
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
      floatingActionButton: FloatingActionButton(
        ////dibujamos el icono
        child: const Icon(Icons.list),
        //evento del bolton
        onPressed: () {
          //le dice a flutter que existe un cambio y le indica que redibuje la interfaz
          setState(() {
            mostrarLista = !mostrarLista;
          });
        },
      ),
    );
  }
}
//Lic. apruebenos, somos muy listos nuestro iq es mayor al promedio