
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

const Color cream = Color(0xFFFFF5F6);
const Color blush = Color(0xFFFCEEF1);
const Color dustyRose = Color(0xFFE8BFC8);
const Color rose = Color(0xFFAD7887);
const Color darkRose = Color(0xFF59434B);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CozyStay Hotel Reservation',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: rose),
        scaffoldBackgroundColor: cream,
        appBarTheme: const AppBarTheme(
          backgroundColor: cream,
          foregroundColor: darkRose,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: dustyRose),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: rose, width: 1.5),
          ),
        ),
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
  bool _showDateErrors = false;

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _selectDate(bool isCheckIn) async {
    final now = DateTime.now();

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: isCheckIn
          ? now
          : _checkIn!.add(const Duration(days: 1)),
      firstDate: isCheckIn
          ? now
          : _checkIn!.add(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 365)),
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
    setState(() {
      _showDateErrors = true;
    });

    final formValid = _formKey.currentState!.validate();
    final datesValid = _checkIn != null &&
        _checkOut != null &&
        _checkOut!.isAfter(_checkIn!);

    if (formValid && datesValid) {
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

  Widget _sectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Icon(icon, color: rose, size: 19),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: darkRose,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _dateField({
    required String title,
    required IconData icon,
    required DateTime? date,
    required VoidCallback onPressed,
    required String hint,
    required bool showError,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(title, icon),
        OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 54),
            alignment: Alignment.centerLeft,
            foregroundColor: darkRose,
            backgroundColor: Colors.white,
            side: const BorderSide(color: dustyRose),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Row(
              key: ValueKey(date?.toString() ?? hint),
              children: [
                Icon(
                  date == null
                      ? Icons.calendar_month
                      : Icons.check_circle,
                  color: rose,
                ),
                const SizedBox(width: 10),
                Text(date == null ? hint : _formatDate(date)),
              ],
            ),
          ),
        ),
        if (showError && date == null)
          const Padding(
            padding: EdgeInsets.only(top: 6, left: 8),
            child: Text(
              'Please select a date',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.hotel, color: rose),
            SizedBox(width: 9),
            Text(
              'CozyStay',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE8BFC8), Color(0xFFD69AAA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.spa,
                      color: Colors.white,
                      size: 32,
                    ),
                    SizedBox(height: 14),
                    Text(
                      'Your comfort,',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      'our priority.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'A little getaway, a lot of happiness.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Make a Reservation',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: darkRose,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Please enter your details below.',
                style: TextStyle(color: rose),
              ),

              const SizedBox(height: 22),

              _sectionTitle('Guest Name', Icons.person_outline),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'Enter your name',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              _sectionTitle('Email Address', Icons.email_outlined),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'Enter your email',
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

              const SizedBox(height: 20),

              _dateField(
                title: 'Check-in Date',
                icon: Icons.login,
                date: _checkIn,
                onPressed: () => _selectDate(true),
                hint: 'Select check-in date',
                showError: _showDateErrors,
              ),

              const SizedBox(height: 18),

              _dateField(
                title: 'Check-out Date',
                icon: Icons.logout,
                date: _checkOut,
                onPressed: _checkIn == null
                    ? () {}
                    : () => _selectDate(false),
                hint: _checkIn == null
                    ? 'Select check-in date first'
                    : 'Select check-out date',
                showError: _showDateErrors,
              ),

              const SizedBox(height: 20),

              _sectionTitle('Number of Guests', Icons.people_outline),
              DropdownButtonFormField<int>(
                initialValue: _guests,
                decoration: const InputDecoration(),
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

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: _bookRoom,
                  icon: const Icon(Icons.hotel),
                  label: const Text(
                    'Find My Room',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: rose,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),
              const Center(
                child: Text(
                  'A little comfort goes a long way ♡',
                  style: TextStyle(
                    color: rose,
                    fontStyle: FontStyle.italic,
                    fontSize: 12,
                  ),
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

  Widget _roomCard({
    required String name,
    required String description,
    required String price,
    required IconData icon,
    required String capacity,
    required int delay,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 650 + delay),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 25 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Card(
        color: Colors.white,
        elevation: 2,
        shadowColor: rose.withValues(alpha: 0.15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: dustyRose),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 135,
              width: double.infinity,
              color: blush,
              child: Icon(
                icon,
                size: 75,
                color: rose,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: darkRose,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    description,
                    style: const TextStyle(color: rose),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      const Icon(
                        Icons.people_outline,
                        size: 18,
                        color: rose,
                      ),
                      const SizedBox(width: 6),
                      Text(capacity),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Divider(color: dustyRose),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            price,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: rose,
                            ),
                          ),
                          const Text(
                            'per night',
                            style: TextStyle(
                              fontSize: 12,
                              color: darkRose,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8E6EB),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              size: 15,
                              color: Color(0xFF94718A),
                            ),
                            SizedBox(width: 5),
                            Text(
                              'Available',
                              style: TextStyle(
                                color: Color(0xFF94718A),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Our Rooms',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE8BFC8), Color(0xFFD69AAA)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.favorite, color: Colors.white, size: 28),
                SizedBox(height: 12),
                Text(
                  'Find your perfect stay',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'Relax, unwind and feel at home.',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Available Rooms',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: darkRose,
            ),
          ),
          const SizedBox(height: 15),

          _roomCard(
            name: 'Standard Room',
            description: 'A cosy space for a comfortable stay.',
            price: 'RM150',
            icon: Icons.bed,
            capacity: 'Up to 2 guests',
            delay: 0,
          ),

          const SizedBox(height: 18),

          _roomCard(
            name: 'Deluxe Room',
            description: 'Enjoy extra space and added comfort.',
            price: 'RM250',
            icon: Icons.king_bed,
            capacity: 'Up to 4 guests',
            delay: 200,
          ),
        ],
      ),
    );
  }
}
