import 'package:flutter/material.dart';

class InputWidget extends StatelessWidget {
  final TextEditingController longitudeController;
  final TextEditingController latitudeController;
  final void Function(double lat, double lon) onSubmit;
  final GlobalKey<FormState> formKey;

  const InputWidget({
    required this.longitudeController,
    required this.latitudeController,
    required this.onSubmit,
    required this.formKey,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form( 
      key: formKey,
      child: Column(
        children: [
          TextFormField(
            controller: longitudeController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Entrer la longitude',
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Veuillez entrer une longitude';
              }
              final lon = double.tryParse(value);
              if (lon == null || lon < -180 || lon > 180) {
                return 'Veuillez entrer une longitude valide (-180 à 180)';
              }
              return null;
            },
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: latitudeController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Entrer la latitude',
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Veuillez entrer une latitude';
              }
              final lat = double.tryParse(value);
              if (lat == null || lat < -90 || lat > 90) {
                return 'Veuillez entrer une latitude valide (-90 à 90)';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              
              if (formKey.currentState?.validate() == true) {
                final lon = double.parse(longitudeController.text);
                final lat = double.parse(latitudeController.text);
                onSubmit(lat, lon);
              }
            },
            child: const Text('Obtenir la météo'),
          ),
        ],
      ),
    );
  }
}
