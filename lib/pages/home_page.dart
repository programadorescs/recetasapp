import 'package:flutter/material.dart';
import 'package:recetas_app/models/receta_model.dart';
import 'package:recetas_app/widgets/dropdown_card_custom.dart';
import 'package:recetas_app/widgets/receta_card_widget.dart';
import 'package:recetas_app/widgets/textformfield_custom.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController _titleController = TextEditingController();
  TextEditingController _preparationController = TextEditingController();
  TextEditingController _imageController = TextEditingController();
  TextEditingController _categoriaController = TextEditingController();
  String? categoria;
  final _formkey = GlobalKey<FormState>();

  RecetaModel recetaWafles = RecetaModel(
    title: "Wafles",
    preparation:
        "Luego con un colador tamizamos la harina y el polvo de hornear. Luego los incluimos en la mezcla anterior y mezclamos hasta formar una pasta lisa y uniforme.Calentamos la waflera a la temperatura deseada y rociamos aceite en spray. Luego, colocamos la mezcla dentro y dejamoscocinar.Una vez listo, retirar el waffle, disponer sobre un plato y decorar con crema chantilly, frutillas, arándanos, hojas de menta y un generoso chorro de miel.",
    urlImage:
        "https://images.pexels.com/photos/789327/pexels-photo-789327.jpeg",
    categoria: "Postres",
  );

  List<RecetaModel> recetasList = [];

  String? selectedPais;
  List<String> paises = ["Entrada", "Sopa", "Segundo", "Postre"];

  @override
  void initState() {
    super.initState();
    recetasList.add(recetaWafles);
  }

  @override
  Widget build(BuildContext context) {
    //Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xff0C3248),
      appBar: AppBar(
        backgroundColor: Color(0xff0C3248),
        foregroundColor: Colors.white,
        title: Text("App de recetas"),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: SingleChildScrollView(
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  TextformfieldCustom(
                    controller: _titleController,
                    hintText: "Ingresa el título",
                    iconData: Icons.title,
                  ),
                  SizedBox(height: 16),
                  TextformfieldCustom(
                    controller: _preparationController,
                    hintText: "Ingresa la preparación",
                    iconData: Icons.list,
                    maxLines: 3,
                  ),
                  SizedBox(height: 16),
                  TextformfieldCustom(
                    controller: _imageController,
                    hintText: "Ingresa la url de la imagen",
                    iconData: Icons.image,
                  ),
                  SizedBox(height: 16),
                  DropdownCardCustom(
                    selectedValue: selectedPais,
                    items: paises,
                    onChanged: (value) {
                      setState(() {
                        selectedPais = value;
                        categoria = value;
                      });
                    },
                    hintText: "Selecc. un tipo",
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        if (categoria == null || categoria!.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Debe seleccionar un tipo")),
                          );
                          return;
                        }

                        RecetaModel recetaAux = RecetaModel(
                          title: _titleController.text,
                          preparation: _preparationController.text,
                          urlImage: _imageController.text,
                          categoria: categoria!,
                        );

                        recetasList.add(recetaAux);

                        _titleController.clear();
                        _preparationController.clear();
                        _imageController.clear();
                        _categoriaController.clear();
                        categoria = "";

                        setState(() {});
                      }
                    },
                    child: Text("Registrar receta"),
                  ),
                  SizedBox(height: 16),
                  ...recetasList.map((e) {
                    return Column(
                      children: [
                        RecetaCardWidget(recetaModel: e),
                        SizedBox(height: 8),
                      ],
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
