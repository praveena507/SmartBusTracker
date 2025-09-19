import 'package:bus_tracker/models/bus_model.dart';
import 'package:bus_tracker/ui/passenger/passenger_map.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BusSearchScreen extends StatefulWidget {
  const BusSearchScreen({super.key});

  @override
  _BusSearchScreenState createState() => _BusSearchScreenState();
}

class _BusSearchScreenState extends State<BusSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Bus> _searchResults = [];
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    final busProvider = Provider.of<BusProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Buses'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search by bus number or route',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _searchResults.clear();
                    });
                  },
                ),
              ),
              onChanged: (value) async {
                if (value.length > 2) {
                  setState(() {
                    _isSearching = true;
                  });
                  
                  final results = await busProvider.searchBuses(value);
                  
                  setState(() {
                    _searchResults = results;
                    _isSearching = false;
                  });
                } else {
                  setState(() {
                    _searchResults.clear();
                  });
                }
              },
            ),
          ),
          _isSearching
              ? const Center(child: CircularProgressIndicator())
              : Expanded(
                  child: ListView.builder(
                    itemCount: _searchResults.length,
                    itemBuilder: (context, index) {
                      final bus = _searchResults[index];
                      return ListTile(
                        leading: const Icon(Icons.directions_bus, color: Colors.blue),
                        title: Text('Bus ${bus.number}'),
                        subtitle: Text('Route: ${bus.route}'),
                        trailing: bus.isActive
                            ? const Chip(
                                label: Text('Active', style: TextStyle(color: Colors.white)),
                                backgroundColor: Colors.green,
                              )
                            : const Chip(
                                label: Text('Inactive', style: TextStyle(color: Colors.white)),
                                backgroundColor: Colors.grey,
                              ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PassengerMapScreen(bus: bus),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}