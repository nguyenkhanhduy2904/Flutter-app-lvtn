import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/feature/address/presentation/widget/address_auto_complete_search.dart';
import 'package:restaurant_app_fe/share/model/address.dart';

class TestWidgetPage extends StatefulWidget {
  const TestWidgetPage({super.key});
  @override
  State<StatefulWidget> createState() => _TestWidgetPageState();
}

class _TestWidgetPageState extends State<TestWidgetPage> {
  Address? selectedAddress;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Address Autocomplete Test')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AddressAutoCompleteSearch(
              onAddressSelected: (address) {
                setState(() {
                  selectedAddress = address;
                });
              },
            ),

            const SizedBox(height: 24),

            const Text(
              'Selected Address',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            if (selectedAddress == null)
              const Text('No address selected yet.')
            else ...[
              Text('Name: ${selectedAddress!.name}'),
              const SizedBox(height: 8),
              Text('Address: ${selectedAddress!.fullAddress}'),
              const SizedBox(height: 8),
              Text('Latitude: ${selectedAddress!.latitude}'),
              const SizedBox(height: 8),
              Text('Longitude: ${selectedAddress!.longitude}'),
            ],
          ],
        ),
        )
       
      ),
    );
  }
}
