import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

// -------------------- APP ENTRY --------------------
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const UniversityApp());
}

// -------------------- APP ROOT --------------------
class UniversityApp extends StatelessWidget {
  const UniversityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'University Attendance App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}

// -------------------- THEME --------------------
class AppTheme {
  static final lightTheme = ThemeData(
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF0052D4),
      secondary: Color(0xFF4364F7),
    ),
    useMaterial3: true,
    textTheme: GoogleFonts.montserratTextTheme(),
  );

  static final darkTheme = ThemeData(
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF1E1E2C),
      secondary: Color(0xFF3D5AFE),
    ),
    textTheme: GoogleFonts.montserratTextTheme(
      ThemeData.dark().textTheme,
    ),
    useMaterial3: true,
  );
}

// -------------------- SPLASH SCREEN --------------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      Theme.of(context).colorScheme.primary.withOpacity(0.95),
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset("assets/icon/U.png", width: 140, height: 140),
              const SizedBox(height: 20),
              Text(
                "University Attendance",
                style: GoogleFonts.montserrat(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------- LOGIN SCREEN --------------------
// -------------------- LOGIN SCREEN --------------------
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  String _role = 'student';

  void _login() async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('email');
    final savedPass = prefs.getString('password');

    if (_emailCtrl.text.isEmpty || _passCtrl.text.isEmpty) {
      _showMsg("Please fill all fields");
      return;
    }

    if (_emailCtrl.text == savedEmail && _passCtrl.text == savedPass) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
          _role == "student" ? const StudentDashboard() : const InstructorDashboard(),
        ),
      );
    } else {
      _showMsg("Invalid credentials. Please register first.");
    }
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.redAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.secondary
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 12,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Login",
                          style: GoogleFonts.montserrat(
                              fontSize: 22, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _emailCtrl,
                        decoration: const InputDecoration(
                          labelText: "Email",
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _passCtrl,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: "Password",
                          prefixIcon: Icon(Icons.lock_outline),
                        ),
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        value: _role,
                        items: const [
                          DropdownMenuItem(
                              value: "student", child: Text("Student")),
                          DropdownMenuItem(
                              value: "instructor", child: Text("Instructor")),
                        ],
                        onChanged: (v) => setState(() => _role = v ?? "student"),
                        decoration: const InputDecoration(
                            labelText: "Select Role",
                            prefixIcon: Icon(Icons.account_circle_outlined)),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                          backgroundColor:
                          Theme.of(context).colorScheme.primary,
                        ),
                        child: const Text("Login",
                            style: TextStyle(color: Colors.white)),
                      ),
                      const SizedBox(height: 10),

                      // ✅ Updated Text Button (Color Fixed)
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const RegisterScreen()));
                        },
                        child: Text(
                          "Don’t have an account? Register",
                          style: GoogleFonts.montserrat(
                            color: Colors.white, // 👈 White text
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            shadows: [
                              Shadow(
                                blurRadius: 2,
                                color: Colors.black.withOpacity(0.4),
                                offset: const Offset(1, 1),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
// -------------------- REGISTRATION SCREEN --------------------
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  void _register() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', _emailCtrl.text);
    await prefs.setString('password', _passCtrl.text);

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text("Registered successfully! Please login."),
      backgroundColor: Colors.green,
    ));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _emailCtrl,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _passCtrl,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: _register,
                child: const Text("Register"),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    minimumSize: const Size.fromHeight(45)))
          ],
        ),
      ),
    );
  }
}

// -------------------- STUDENT DASHBOARD --------------------
class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  List<Map<String, dynamic>> courses = [
    {"name": "Soft Skills", "attendance": 0.86},
    {"name": "Data Structures", "attendance": 0.91},
    {"name": "Algorithms", "attendance": 0.82},
    {"name": "DBMS", "attendance": 0.95},
  ];

  void markAttendance(int index) {
    setState(() {
      double current = courses[index]['attendance'];
      if (current < 1.0) {
        courses[index]['attendance'] = current + 0.01;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Dashboard")),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          final attended = (course["attendance"] * 100).toDouble();
          final missed = (100 - attended).toDouble();

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              title: Text(course["name"],
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle:
              Text("Attendance: ${attended.toStringAsFixed(1)}%"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Hover3DPieChart(
                    attended: attended,
                    missed: missed,
                    color: Colors.blueAccent,
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_task_rounded),
                    onPressed: () => markAttendance(index),
                    tooltip: "Mark Present",
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// -------------------- PIE CHART --------------------
class Hover3DPieChart extends StatelessWidget {
  final double attended;
  final double missed;
  final Color color;

  const Hover3DPieChart({
    super.key,
    required this.attended,
    required this.missed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: PieChart(
        PieChartData(sections: [
          PieChartSectionData(
            color: color,
            value: attended,
            title: '',
            radius: 24,
          ),
          PieChartSectionData(
            color: Colors.grey.withOpacity(0.3),
            value: missed,
            title: '',
            radius: 22,
          ),
        ]),
      ),
    );
  }
}

// -------------------- INSTRUCTOR DASHBOARD --------------------
class InstructorDashboard extends StatelessWidget {
  const InstructorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> students = ["Amit", "Sara", "John", "Priya"];
    return Scaffold(
      appBar: AppBar(title: const Text("Instructor Dashboard")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: students.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(students[index]),
              subtitle: const Text("Present Today: Yes"),
            ),
          );
        },
      ),
    );
  }
}