import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Supermercado Online - Interactivo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CatalogoPage(),
    );
  }
}

class CatalogoPage extends StatefulWidget {
  const CatalogoPage({super.key});

  @override
  State<CatalogoPage> createState() => _CatalogoPageState();
}

class _CatalogoPageState extends State<CatalogoPage> {
  // =======================================================
  // REQUISITO: VARIABLES DE ESTADO INTERACTIVO (DATOS REALES)
  // =======================================================
  final List<Map<String, dynamic>> carritoCompras = [];
  double totalPrecio = 0.0;

  // Lista original adaptada con precios numéricos para poder sumarlos
  final List<Map<String, dynamic>> productos = [
    {
      "nombre": "Leche Entera Cremosita (1L)",
      "descripcion":
          "Leche de vaca pasteurizada, adicionada con vitaminas A y D.",
      "precio": 26.50,
      "img": "https://images.unsplash.com/photo-1550583724-b2692b85b150?w=500",
    },
    {
      "nombre": "Huevo Blanco Fresco (12 pzas)",
      "descripcion":
          "Huevos seleccionados de granja, alto contenido de proteína.",
      "precio": 38.00,
      "img":
          "https://images.unsplash.com/photo-1516448620398-c5f44bf9f441?w=500",
    },
    {
      "nombre": "Pan de Caja Integral (500g)",
      "descripcion":
          "Hecho con granos enteros, ideal para tus sándwiches diarios.",
      "precio": 42.00,
      "img":
          "https://images.unsplash.com/photo-1509440159596-0249088772ff?w=500",
    },
    {
      "nombre": "Plátano Tabasco (1kg)",
      "descripcion":
          "Fruta fresca, en su punto óptimo de maduración y dulce sabor.",
      "precio": 22.00,
      "img":
          "https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=500",
    },
    {
      "nombre": "Manzana Roja Premium (1kg)",
      "descripcion":
          "Manzanas crujientes y seleccionadas, ideales para el snack de la tarde.",
      "precio": 45.00,
      "img": "https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=500",
    },
    {
      "nombre": "Aceite Vegetal de Cocina (1L)",
      "descripcion":
          "Aceite puro de soya, ideal para cocinar todas tus recetas diarias.",
      "precio": 39.50,
      "img":
          "https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=500",
    },
    {
      "nombre": "Café Soluble Clásico (200g)",
      "descripcion":
          "Café puro soluble libre de gluten, sabor y aroma intenso.",
      "precio": 85.00,
      "img":
          "https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=500",
    },
    {
      "nombre": "Cereal de Hojuelas de Maíz (400g)",
      "descripcion":
          "Crujientes hojuelas de maíz tostado enriquecidas con vitaminas.",
      "precio": 49.90,
      "img":
          "https://media.istockphoto.com/id/171587285/es/foto/un-primer-plano-de-un-taz%C3%B3n-de-hojuelas-de-ma%C3%ADz.jpg?s=612x612&w=0&k=20&c=K5Oq5Tqf5H9M1B3L_qfT2rVq9b4O8R3C0_0L5P0M0=",
    },
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    int columnas = 2;
    if (width > 600 && width <= 1000) {
      columnas = 3;
    } else if (width > 1000) {
      columnas = 4;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mi Supermercado en Línea',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[800],
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0, top: 8.0),
            child: Stack(
              children: [
                // REQUISITO 1: Clic en botón para Navegación entre pantallas pasando la lista real y la suma
                IconButton(
                  icon: const Icon(
                    Icons.shopping_cart,
                    color: Colors.white,
                    size: 28,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CarritoPage(
                          carrito: carritoCompras,
                          total: totalPrecio,
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.amber[600],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      '${carritoCompras.length}', // CONTADOR EN TIEMPO REAL DINÁMICO
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Busca tus abarrotes, frutas, lácteos...',
                prefixIcon: Icon(Icons.search, color: Colors.blue[800]),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: GridView.builder(
                itemCount: productos.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columnas,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            color: Colors.grey[100],
                            child: Image.network(
                              productos[index]['img']!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                productos[index]['nombre']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                productos[index]['descripcion']!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '\$${productos[index]['precio'].toStringAsFixed(2)}',
                                    style: TextStyle(
                                      color: Colors.green[700],
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),

                                  // REQUISITO 2: Selección de elementos de la lista e incremento dinámico del Estado
                                  ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        carritoCompras.add(productos[index]);
                                        totalPrecio +=
                                            productos[index]['precio']; // Suma matemática del producto
                                      });

                                      // REQUISITO: Mensaje Informativo mediante Snackbar
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            '${productos[index]['nombre']} añadido al carrito',
                                          ),
                                          duration: const Duration(
                                            milliseconds: 600,
                                          ),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.amber[600],
                                      foregroundColor: Colors.black,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: const Text(
                                      "Agregar",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// NUEVA PANTALLA: DESGLOSE DEL CARRITO Y SUMA
// ==========================================
class CarritoPage extends StatefulWidget {
  final List<Map<String, dynamic>> carrito;
  final double total;

  const CarritoPage({super.key, required this.carrito, required this.total});

  @override
  State<CarritoPage> createState() => _CarritoPageState();
}

class _CarritoPageState extends State<CarritoPage> {
  // Clave global y controladores para cumplir la Validación del Formulario
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mi Carrito de Compras',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[800],
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: widget.carrito.isEmpty
          ? const Center(
              child: Text(
                'Tu carrito está vacío. ¡Regresa y agrega abarrotes!',
                style: TextStyle(fontSize: 16),
              ),
            )
          : Column(
              children: [
                // Vista de los elementos seleccionados en la pantalla anterior
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.carrito.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          top: 10,
                        ),
                        child: ListTile(
                          leading: Image.network(
                            widget.carrito[index]['img']!,
                            width: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(widget.carrito[index]['nombre']!),
                          trailing: Text(
                            '\$${widget.carrito[index]['precio'].toStringAsFixed(2)}',
                            style: TextStyle(
                              color: Colors.green[700],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // CONTENEDOR DE LA SUMA TOTAL EN TIEMPO REAL
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.grey[200],
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total acumulado:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '\$${widget.total.toStringAsFixed(2)}', // Despliegue de la suma
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.green[800],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // REQUISITO 3: VALIDACIÓN DE FORMULARIO EN TIEMPO REAL (Datos de envío/Facturación)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText:
                                'Correo Electrónico para recibir tu ticket',
                            prefixIcon: Icon(Icons.email),
                            border: OutlineInputBorder(),
                          ),
                          // Lógica de validación requerida en la rúbrica
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'El correo es obligatorio para procesar el pedido';
                            }
                            if (!value.contains('@') || !value.contains('.')) {
                              return 'Formato inválido. Asegúrate de incluir un "@" y un "."';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[800],
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 45),
                          ),
                          onPressed: () {
                            // Ejecuta la validación del campo de texto
                            if (_formKey.currentState!.validate()) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '¡Pedido confirmado! Tu ticket se envió a ${_emailController.text}',
                                  ),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Por favor, ingresa un correo válido antes de pagar',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          child: const Text(
                            'Finalizar Compra y Pagar',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
