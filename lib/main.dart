import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Lugares Turísticos de Ecuador';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: const SingleChildScrollView(
          child: Column(
            children: [
              // 1. Chimborazo
              ImageSection(image: 'images/chimborazo.jpg'),
              TitleSection(
                name: 'Volcán Chimborazo',
                location: 'Riobamba, Chimborazo',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'El Chimborazo es el volcán y montaña más alta de Ecuador con '
                    '6,263 metros sobre el nivel del mar. Conocido como el "Coloso de los Andes", '
                    'es el punto más alejado del centro de la Tierra debido a la forma elipsoidal '
                    'del planeta. Su cumbre está cubierta de nieves perpetuas y glaciares. '
                    'Es un destino popular para andinistas experimentados y ofrece paisajes '
                    'espectaculares del páramo andino y la fauna silvestre como vicuñas.',
              ),
              
              // 2. Galápagos
              ImageSection(image: 'images/galapagos.jpg'),
              TitleSection(
                name: 'Islas Galápagos',
                location: 'Archipiélago de Galápagos',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'Las Islas Galápagos son un archipiélago volcánico en el Océano Pacífico, '
                    'famoso mundialmente por su biodiversidad única que inspiró la teoría de la '
                    'evolución de Charles Darwin. Aquí encontrarás especies endémicas como las '
                    'tortugas gigantes, iguanas marinas, piqueros de patas azules y lobos marinos. '
                    'Las islas son Patrimonio Natural de la Humanidad y ofrecen experiencias '
                    'únicas de snorkel, buceo y observación de vida silvestre.',
              ),
              
              // 3. Mitad del Mundo
              ImageSection(image: 'images/mitadmundo.jpg'),
              TitleSection(
                name: 'Mitad del Mundo',
                location: 'San Antonio de Pichincha, Quito',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'La Mitad del Mundo es un monumento y complejo turístico que marca la línea '
                    'ecuatorial, la latitud 0°0\'0". Aquí puedes pararte con un pie en cada hemisferio '
                    'del planeta. El complejo incluye un museo etnográfico, planetario, y diversas '
                    'exhibiciones culturales. Es uno de los destinos más visitados de Ecuador, '
                    'donde puedes experimentar fenómenos únicos relacionados con la gravedad y '
                    'aprender sobre las culturas precolombinas del país.',
              ),
              
              // 4. Panecillo
              ImageSection(image: 'images/panecillo.jpg'),
              TitleSection(
                name: 'El Panecillo',
                location: 'Centro Histórico, Quito',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'El Panecillo es una elevación natural de 3,000 metros de altura ubicada en el '
                    'corazón de Quito. En su cima se encuentra la estatua de la Virgen de Quito, '
                    'también conocida como la Virgen Legarda o Virgen de El Panecillo, una escultura '
                    'de aluminio de 45 metros de altura. Desde este mirador se puede apreciar una '
                    'vista panorámica espectacular de 360 grados de la ciudad de Quito, su Centro '
                    'Histórico y los volcanes que rodean la capital ecuatoriana.',
              ),
              
              // 5. Yaguar
              ImageSection(image: 'images/yaguar.jpg'),
              TitleSection(
                name: 'Laguna del Quilotoa',
                location: 'Sierra Ecuatoriana',
              ),
              ButtonSection(),
              TextSection(
                description:
                    'La Laguna del Qulotoa es un volcán lleno de agua en su cráter de 3 Kilómetros de diámetro '
                    'La Laguna de Quilotoa es una zona muy pobre en vegetación, debido a sus quebradas y pendientes '
                    'En los alrededores de la laguna podemos observar algunas especies de chuquiraguas, sacha chocho, pumamaqui, yanaquiro, campanero, entre otras. '
                    'Su nombre proviene de dos vocablos quichuas “quiru” que quiere decir diente y “toa” que significa princesa o reina.  '
                    'Además de la laguna de color verde esmeralda, aunque su color depende de la temporada, rayos del sol y sombra de las nubes '
                    'se puede realizar varios deportes como el senderismo alrededor del volcán, paseo en bote o kayak, además se puede observar mamíferos como venados, lobos de páramo, conejos, zorros entre otros.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          Icon(Icons.star, color: Colors.red[500]),
          const Text('41'),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'CALL'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'ROUTE'),
          ButtonWithText(color: color, icon: Icons.share, label: 'SHARE'),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}