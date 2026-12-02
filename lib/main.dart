
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CozyStay Hotel Reservation',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.brown),
      ),
      home: const ReservationScreen(),
    );
  }
}

class ReservationScreen extends StatefulWidget {
  const ReservationScreen({super.key});

  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  DateTime? _checkIn;
  DateTime? _checkOut;
  int _guests = 1;

  Future<void> _selectDate(bool isCheckIn) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (selectedDate != null) {
      setState(() {
        if (isCheckIn) {
          _checkIn = selectedDate;
          if (_checkOut != null &&
              !_checkOut!.isAfter(selectedDate)) {
            _checkOut = null;
          }
        } else {
          _checkOut = selectedDate;
        }
      });
    }
  }

  void _bookRoom() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const AvailableRoomsScreen(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hotel Reservation'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome to CozyStay',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text('Please enter your reservation details.'),
              const SizedBox(height: 24),

              const Text('Guest Name'),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'Enter your name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),
              const Text('Email Address'),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'Enter your email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                      .hasMatch(value.trim())) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),
              const Text('Check-in Date'),
              OutlinedButton(
                onPressed: () => _selectDate(true),
                child: Text(
                  _checkIn == null
                      ? 'Select check-in date'
                      : '${_checkIn!.day}/${_checkIn!.month}/${_checkIn!.year}',
                ),
              ),
              if (_checkIn == null)
                const Text(
                  'Please select a check-in date',
                  style: TextStyle(color: Colors.red),
                ),

              const SizedBox(height: 16),
              const Text('Check-out Date'),
              OutlinedButton(
                onPressed: _checkIn == null
                    ? null
                    : () async {
                        final selectedDate = await showDatePicker(
                          context: context,
                          initialDate: _checkIn!.add(
                            const Duration(days: 1),
                          ),
                          firstDate: _checkIn!.add(
                            const Duration(days: 1),
                          ),
                          lastDate: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                        );

                        if (selectedDate != null) {
                          setState(() {
                            _checkOut = selectedDate;
                          });
                        }
                      },
                child: Text(
                  _checkOut == null
                      ? 'Select check-out date'
                      : '${_checkOut!.day}/${_checkOut!.month}/${_checkOut!.year}',
                ),
              ),
              if (_checkOut == null)
                const Text(
                  'Please select a check-out date',
                  style: TextStyle(color: Colors.red),
                ),

              const SizedBox(height: 16),
              const Text('Number of Guests'),
              DropdownButtonFormField<int>(
                initialValue: _guests,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                items: List.generate(
                  5,
                  (index) => DropdownMenuItem(
                    value: index + 1,
                    child: Text('${index + 1} Guest(s)'),
                  ),
                ),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _guests = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _bookRoom,
                  child: const Text('Book Room'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AvailableRoomsScreen extends StatelessWidget {
  const AvailableRoomsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Rooms'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Choose Your Room',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.bed, size: 60),
                  const Text(
                    'Standard Room',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text('Comfortable room for 2 guests.'),
                  const SizedBox(height: 8),
                  const Text('RM150 per night'),
                  const SizedBox(height: 8),
                  const Text('Availability: Available'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.king_bed, size: 60),
                  const Text(
                    'Deluxe Room',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text('Spacious room for 4 guests.'),
                  const SizedBox(height: 8),
                  const Text('RM250 per night'),
                  const SizedBox(height: 8),
                  const Text('Availability: Available'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
