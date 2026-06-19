import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:video_player/video_player.dart';

/// Wide tables scroll horizontally; narrow tables stay centered on screen.
class CenteredScrollableDataTable extends StatelessWidget {
  const CenteredScrollableDataTable({
    super.key,
    required this.columns,
    required this.rows,
  });

  final List<DataColumn> columns;
  final List<DataRow> rows;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: Center(
              child: DataTable(columns: columns, rows: rows),
            ),
          ),
        );
      },
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        fontFamily: 'PTSerif',
        appBarTheme: const AppBarTheme(
          titleTextStyle: TextStyle(
            fontFamily: 'Oswald',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontFamily: 'Oswald',
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            fontFamily: 'Oswald',
            fontWeight: FontWeight.w600,
          ),
          titleLarge: TextStyle(
            fontFamily: 'Oswald',
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 210, 210),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                const Text(
                  "Registration Page",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 30),

                TextField(
                  decoration: InputDecoration(
                    hintText: "Enter your Name",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  decoration: InputDecoration(
                    hintText: "Enter Email Address",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter Password",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Confirm Password",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text("Register"),
                  ),
                ),

                TextButton(
                  style: TextButton.styleFrom(foregroundColor: Colors.blue),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  child: const Text('Login'),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 210, 210),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: SizedBox(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                const SizedBox(height: 40),
                const Text(
                  "Welcome Back",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30, width: 350),

                const Text(
                  "Login to Continue",
                  style: TextStyle(
                    color: Color.fromARGB(255, 94, 8, 8),
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 30),
                TextField(
                  decoration: InputDecoration(
                    filled: true,
                    hintText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    filled: true,
                    hintText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ),
                      );
                    },
                    child: const Text("login"),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgetPswd(),
                      ),
                    );
                  },
                  child: const Text("Forget Password?"),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ForgetPswd extends StatelessWidget {
  const ForgetPswd({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reset password"),
        backgroundColor: const Color.fromARGB(255, 119, 226, 213),
        foregroundColor: Colors.black87,
      ),
      backgroundColor: const Color.fromARGB(255, 119, 226, 213),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                const Text(
                  "Reset your Password",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.cyanAccent,
                  ),
                ),
                const SizedBox(height: 30),
                TextField(
                  decoration: InputDecoration(
                    filled: true,
                    hintText: "Enter your Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    filled: true,
                    hintText: "Enter New Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    filled: true,
                    hintText: "Re-enter your password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Done"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Welcome to Home Screen",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 134, 110, 39),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "This is subtitle text: For next 10 days I will add more screens",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Color.fromARGB(255, 1, 80, 120),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Extra line as an example..",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10, color: Colors.green),
            ),
            const SizedBox(height: 16),
            CenteredScrollableDataTable(
              columns: const [
                DataColumn(label: Text("Date")),
                DataColumn(label: Text("Name")),
                DataColumn(label: Text("Screen")),
              ],
              rows: [
                DataRow(
                  cells: [
                    const DataCell(Text("14-05-2026")),
                    const DataCell(Text("Table Page")),
                    DataCell(
                      const Text(
                        "Table Page",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const UserTablePage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text("14-05-2026")),
                    const DataCell(Text("Cards Layout")),
                    DataCell(
                      const Text(
                        "Card Page",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Usercardpage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text("14-05-2026")),
                    const DataCell(Text("Calendar / to-do")),
                    DataCell(
                      const Text(
                        "Calendar",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CalenderPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text("15-05-2026")),
                    const DataCell(Text("Registration Form")),
                    DataCell(
                      const Text(
                        "Registration",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const RegistrationFormScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text("15-05-2026")),
                    const DataCell(Text("Basic loops and Statements")),
                    DataCell(
                      const Text(
                        "Loops and Statements",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DartBasisScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                DataRow(
                  cells: [
                    const DataCell(Text("15-05-2026")),
                    const DataCell(Text("Widget Showcase Screen")),
                    DataCell(
                      const Text(
                        "Widget Showcase",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const WidgetShowcaseScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text("18-05-2026")),
                    const DataCell(Text("Media Screen")),
                    DataCell(
                      const Text(
                        "Media Screen(Image)",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MediaScreenPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text("18-05-2026")),
                    const DataCell(Text("Video Screen")),
                    DataCell(
                      const Text(
                        "Media Screen(Video)",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const VideoPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text("19-05-2026")),
                    const DataCell(Text("Calculator Screen")),
                    DataCell(
                      const Text(
                        "Calculator",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CalculatorPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text("25-05-2026")),
                    const DataCell(Text("Grade and Marks Calculator")),
                    DataCell(
                      const Text(
                        "Grades and Marks",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const GradeCalculator(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text("25-5-2026")),
                    const DataCell(Text("Leap Year Checking")),
                    DataCell(
                      const Text(
                        "Leap Year",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LeapYearPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class UserTablePage extends StatelessWidget {
  const UserTablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Table"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    "Welcome to Table Page",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(238, 25, 121, 59),
                    ),
                  ),
                  const Text(
                    "This is Day-1 of add a screen",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  CenteredScrollableDataTable(
                    columns: const [
                      DataColumn(label: Text("Name")),
                      DataColumn(label: Text("Email")),
                      DataColumn(label: Text("Age")),
                      DataColumn(label: Text("DOB")),
                      DataColumn(label: Text("City")),
                      DataColumn(label: Text("Address")),
                    ],
                    rows: const [
                      DataRow(
                        cells: [
                          DataCell(Text("John Joi")),
                          DataCell(Text("john098737@gmail.com")),
                          DataCell(Text("25")),
                          DataCell(Text("09-01-1999")),
                          DataCell(Text("NY")),
                          DataCell(Text("stresst - 11, Ohio society")),
                        ],
                      ),
                      DataRow(
                        cells: [
                          DataCell(Text("Kim Choye")),
                          DataCell(Text("choleokim08738@gmail.com")),
                          DataCell(Text("20")),
                          DataCell(Text("10-07-2006")),
                          DataCell(Text("Paris")),
                          DataCell(Text("House No. 987763")),
                        ],
                      ),
                      DataRow(
                        cells: [
                          DataCell(Text("Summer")),
                          DataCell(Text("summmmy24@gmail.com")),
                          DataCell(Text("22")),
                          DataCell(Text("16-03-2004")),
                          DataCell(Text("London")),
                          DataCell(Text("1927CD, downstreet near LPY")),
                        ],
                      ),
                      DataRow(
                        cells: [
                          DataCell(Text("Summer")),
                          DataCell(Text("summmmy24@gmail.com")),
                          DataCell(Text("22")),
                          DataCell(Text("16-03-2004")),
                          DataCell(Text("London")),
                          DataCell(Text("1927CD, downstreet near LPY")),
                        ],
                      ),
                      DataRow(
                        cells: [
                          DataCell(Text("Kim Choye")),
                          DataCell(Text("choleokim08738@gmail.com")),
                          DataCell(Text("20")),
                          DataCell(Text("10-07-2006")),
                          DataCell(Text("Paris")),
                          DataCell(Text("House No. 987763")),
                        ],
                      ),
                      DataRow(
                        cells: [
                          DataCell(Text("Summer")),
                          DataCell(Text("summmmy24@gmail.com")),
                          DataCell(Text("22")),
                          DataCell(Text("16-03-2004")),
                          DataCell(Text("London")),
                          DataCell(Text("1927CD, downstreet near LPY")),
                        ],
                      ),
                      DataRow(
                        cells: [
                          DataCell(Text("John Joi")),
                          DataCell(Text("john098737@gmail.com")),
                          DataCell(Text("25")),
                          DataCell(Text("09-01-1999")),
                          DataCell(Text("NY")),
                          DataCell(Text("stresst - 11, Ohio society")),
                        ],
                      ),
                      DataRow(
                        cells: [
                          DataCell(Text("Summer")),
                          DataCell(Text("summmmy24@gmail.com")),
                          DataCell(Text("22")),
                          DataCell(Text("16-03-2004")),
                          DataCell(Text("London")),
                          DataCell(Text("1927CD, downstreet near LPY")),
                        ],
                      ),
                      DataRow(
                        cells: [
                          DataCell(Text("Kim Choye")),
                          DataCell(Text("choleokim08738@gmail.com")),
                          DataCell(Text("20")),
                          DataCell(Text("10-07-2006")),
                          DataCell(Text("Paris")),
                          DataCell(Text("House No. 987763")),
                        ],
                      ),
                      DataRow(
                        cells: [
                          DataCell(Text("John Joi")),
                          DataCell(Text("john098737@gmail.com")),
                          DataCell(Text("25")),
                          DataCell(Text("09-01-1999")),
                          DataCell(Text("NY")),
                          DataCell(Text("stresst - 11, Ohio society")),
                        ],
                      ),
                    ],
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

//card layout (data Model)
class TableCard {
  final String title;
  final String date;
  final String link;

  const TableCard({
    required this.title,
    required this.date,
    required this.link,
  });
}

//card layout page
class Usercardpage extends StatelessWidget {
  const Usercardpage({super.key});

  static const cards = [
    //add cards from here
    TableCard(title: 'User Table', date: "14 May 2026", link: 'UserTablePage'),
    TableCard(title: 'Calender', date: "14 May 2026", link: 'CalenderPage'),
    TableCard(
      title: 'Registration From',
      date: '15 May 2026',
      link: 'RegistrationFormScreen',
    ),
    TableCard(
      title: 'Dart Basic Loops and Statement',
      date: '15 May 2026',
      link: 'DartBasisScreen',
    ),
    TableCard(
      title: 'Widgets Showcase',
      date: '15 May 2026',
      link: 'WidgetShowcaseScreen',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Card"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxW = constraints.maxWidth;
          final crossCount = math.max(1, math.min(4, (maxW / 160).floor()));
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Cards Layout",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  color: Color.fromARGB(255, 3, 87, 78),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    itemCount: cards.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossCount,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: crossCount > 3 ? 1.9 : 1.8,
                    ),
                    itemBuilder: (context, index) {
                      final card = cards[index];
                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            Widget page;

                            switch (card.link) {
                              case 'UserTablePage':
                                page = const UserTablePage();
                                break;

                              case 'RegistrationFormScreen':
                                page = const RegistrationFormScreen();
                                break;

                              case 'CalenderPage':
                                page = const CalenderPage();
                                break;

                              case 'DartBasisScreen':
                                page = const DartBasisScreen();
                                break;

                              case 'WidgetShowcaseScreen':
                                page = const WidgetShowcaseScreen();
                                break;

                              default:
                                page = const Usercardpage();
                            }

                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => page),
                            );
                          },
                          borderRadius: BorderRadius.circular(9),
                          child: Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: Colors.cyan.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(9),
                                    ),
                                    child: const Icon(
                                      Icons.table_chart_outlined,
                                      color: Colors.teal,
                                      size: 24,
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        card.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        card.date,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    //itembuilder
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

//to-do & calender
class CalenderPage extends StatefulWidget {
  const CalenderPage({super.key});

  @override
  State<CalenderPage> createState() => _CalenderPageState();
}

class _CalenderPageState extends State<CalenderPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  final Map<DateTime, List<String>> _tasks = {};
  final _controller = TextEditingController();

  List<String> _dayTasks(DateTime d) {
    final key = DateTime(d.year, d.month, d.day);
    return _tasks[key] ?? const [];
  }

  void _add() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      final key = DateTime(
        _selectedDay.year,
        _selectedDay.month,
        _selectedDay.day,
      );
      _tasks[key] = [...?_tasks[key], _controller.text.trim()];
      _controller.clear();
    });
  }

  void _delete(int index) {
    final key = DateTime(
      _selectedDay.year,
      _selectedDay.month,
      _selectedDay.day,
    );
    final list = _tasks[key];
    if (list == null || index < 0 || index >= list.length) return;
    setState(() {
      list.removeAt(index);
      if (list.isEmpty) {
        _tasks.remove(key);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasks = _dayTasks(_selectedDay);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Calendar"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: Column(
        children: [
          // ── calendar ──────────────────────────────
          LayoutBuilder(
            builder: (context, constraints) {
              final hPad = (constraints.maxWidth * 0.06).clamp(12.0, 80.0);
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad),
                child: TableCalendar<String>(
                  firstDay: DateTime(2020),
                  lastDay: DateTime(2030),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  onPageChanged: (focusedDay) {
                    setState(() => _focusedDay = focusedDay);
                  },
                  eventLoader: _dayTasks,
                  rowHeight: 40,
                  daysOfWeekHeight: 32,
                  calendarFormat: CalendarFormat.month,
                  availableCalendarFormats: const {
                    CalendarFormat.month: 'Month',
                  },
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    headerPadding: EdgeInsets.symmetric(vertical: 6),
                  ),
                  calendarStyle: const CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: Color.fromARGB(255, 103, 198, 176),
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: BoxDecoration(
                      color: Colors.teal,
                      shape: BoxShape.circle,
                    ),
                    markerDecoration: BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            },
          ),

          const Divider(),

          // ── add task input ────────────────────────
          LayoutBuilder(
            builder: (context, constraints) {
              final hPad = (constraints.maxWidth * 0.06).clamp(12.0, 80.0);
              return Padding(
                padding: EdgeInsets.fromLTRB(hPad, 8, hPad, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: 'Add a task...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                        ),
                        onSubmitted: (_) => _add(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _add,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Add'),
                    ),
                  ],
                ),
              );
            },
          ),

          // ── task list ─────────────────────────────
          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text(
                      'No tasks for this day',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final hPad = (constraints.maxWidth * 0.06).clamp(
                        12.0,
                        80.0,
                      );
                      return ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        itemCount: tasks.length,
                        itemBuilder: (context, i) => Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_circle_outline,
                                  color: Colors.teal,
                                ),
                                const SizedBox(width: 12),
                                Expanded(child: Text(tasks[i])),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  onPressed: () => _delete(i),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

//registration form
class RegistrationFormScreen extends StatefulWidget {
  const RegistrationFormScreen({super.key});

  @override
  State<RegistrationFormScreen> createState() => _RegistrationFormScreenState();
}

class _RegistrationFormScreenState extends State<RegistrationFormScreen> {
  final _formkey = GlobalKey<FormState>();
  String gender = "Male";
  String? selectedState;
  String? selectedProfession;

  DateTime? selectDate;

  bool flutterSkill = false;
  bool pythonSkill = false;
  bool aiSkill = false;

  bool notification = false;
  bool acceptTerms = false;

  double experienceLevel = 1;

  List<String> states = [
    "Gujarat",
    "Maharashtra",
    "Rajasthan",
    "Madhya Pradesh",
    "Punjab",
    "Assam",
    "Delhi",
  ];

  List<String> professions = [
    "Student",
    "Developer",
    "Desginer",
    "Teacher",
    "Business",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: 500,
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  const Text(
                    "This is day-2 of adding more screens",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),

                  const SizedBox(height: 30),
                  const Text(
                    "Registration Form",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                  const SizedBox(height: 13),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "Full Name",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 13),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: "Email address",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                  ),

                  const SizedBox(height: 13),
                  TextFormField(
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                  ),

                  const SizedBox(height: 13),
                  TextFormField(
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: "Address",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.home),
                    ),
                  ),

                  const SizedBox(height: 13),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "City",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.location_city),
                    ),
                  ),

                  const SizedBox(height: 13),
                  DropdownButtonFormField<String>(
                    initialValue: selectedState,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.map),
                    ),

                    items: states.map((state) {
                      return DropdownMenuItem<String>(
                        value: state,
                        child: Text(state),
                      );
                    }).toList(),

                    onChanged: (value) {
                      setState(() {
                        selectedState = value;
                      });
                    },
                  ),

                  const SizedBox(height: 13),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Pincode",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.pin_drop),
                    ),
                  ),

                  const SizedBox(height: 17),
                  const Text(
                    "Gender",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  RadioGroup<String>(
                    groupValue: gender,
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => gender = value);
                      }
                    },
                    child: Column(
                      children: const [
                        RadioListTile<String>(
                          title: Text("Male"),
                          value: "Male",
                        ),
                        RadioListTile<String>(
                          title: Text("Female"),
                          value: "Female",
                        ),
                        RadioListTile<String>(
                          title: Text("Prefer not to say"),
                          value: "Prefer Not to say",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 17),
                  DropdownButtonFormField(
                    initialValue: selectedProfession,
                    decoration: InputDecoration(
                      labelText: "Profession",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.work),
                    ),

                    items: professions.map((profession) {
                      return DropdownMenuItem(
                        value: profession,
                        child: Text(profession),
                      );
                    }).toList(),

                    onChanged: (value) {
                      setState(() {
                        selectedProfession = value;
                      });
                    },
                  ),

                  const SizedBox(height: 15),
                  SizedBox(
                    width: 400,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formkey.currentState?.validate() ?? false) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Submitted!')),
                          );
                        }
                      },
                      child: const Text("Submitt"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//Control/Condition Statements
class DartBasisScreen extends StatelessWidget {
  const DartBasisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> fruits = ["Mango", "Kiwi", "Melons", "Apple", "Strawberries"];

    int marks = 30;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dart Basics"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "For Loop",

              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            for (var i = 1; i <= 5; i++)
              Text("Fruits $i", style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 25),
            const Divider(),
            const Text("Even/Odd", style: TextStyle(fontSize: 22)),
            for (int i = 1; i <= 5; i++)
              Text(i % 2 == 0 ? "$i -> Even" : "$i -> Odd"),
            const SizedBox(height: 25),
            const Divider(),
            const Text(
              "Fruit List",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            for (String fruit in fruits)
              ListTile(
                leading: const Icon(Icons.food_bank_rounded),
                title: Text(fruit),
              ),
            const SizedBox(height: 25),
            const Divider(),
            const Text(
              "Result Check",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              marks >= 35 ? "$marks -> Pass" : "$marks -> Fail",

              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 25),
            const Divider(),
            //table
            const Text(
              "Table of 2",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            for (int i = 1; i <= 10; i++) Text("2 * $i = ${2 * i}"),
          ],
        ),
      ),
    );
  }
}

//Widget Showcase Screen
class WidgetShowcaseScreen extends StatelessWidget {
  const WidgetShowcaseScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Widgets"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    margin: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 33, 71, 102),
                      borderRadius: BorderRadius.circular(9),

                      boxShadow: [
                        BoxShadow(blurRadius: 10, offset: const Offset(4, 5)),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 30,
                    ),
                    child: Text(
                      "My box showcase",
                      style: TextStyle(
                        color: Color.fromARGB(255, 193, 234, 255),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    width: 300,
                    height: 150,
                    margin: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 141, 55, 107),
                      borderRadius: BorderRadius.circular(9),

                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          offset: const Offset(4, 5),
                          color: const Color.fromARGB(255, 198, 198, 75),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 30,
                    ),
                    child: Text(
                      "My box showcase",
                      style: TextStyle(
                        color: Color.fromARGB(255, 247, 193, 255),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    width: 400,
                    height: 150,
                    margin: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(160, 117, 74, 58),
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          blurRadius: 50,
                          offset: const Offset(10, 12),
                          color: const Color.fromARGB(255, 255, 90, 145),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 30,
                    ),
                    child: Text(
                      "My box Shadow",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 255, 232, 198),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Oswald",
                      ),
                    ),
                  ),
                  Container(
                    width: 190,
                    height: 300,
                    margin: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey,
                      borderRadius: BorderRadius.circular(12),

                      boxShadow: [
                        BoxShadow(
                          blurRadius: 25,
                          offset: const Offset(10, 12),
                          color: Colors.limeAccent,
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 30,
                    ), //for text
                    child: Text(
                      "This is box number 4",
                      style: TextStyle(
                        color: Colors.tealAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//image
class MediaScreenPage extends StatelessWidget {
  const MediaScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Media Screen"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Text(
              "This is day - 3 of creating new screen",
              style: TextStyle(fontSize: 14, color: Colors.purple),
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 300,
                    height: 200,
                    padding: EdgeInsets.all(12),
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: AssetImage("assets/images/uhm..am i normal.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: 180,
                    height: 200,
                    padding: EdgeInsets.all(12),
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage("assets/images/fight me.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 200,
                    height: 250,
                    padding: EdgeInsets.all(12),
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: AssetImage("assets/images/wakanda.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    width: 320,
                    height: 250,
                    padding: EdgeInsets.all(12),
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage("assets/images/wtf.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//video
class VideoWidgetScreen extends StatefulWidget {
  final String videoPath;
  const VideoWidgetScreen({super.key, required this.videoPath});

  @override
  State<VideoWidgetScreen> createState() => _VideoWidgetScreen();
}

class _VideoWidgetScreen extends State<VideoWidgetScreen> {
  late VideoPlayerController controller;

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.asset(widget.videoPath);
    controller.initialize().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final initialized = controller.value.isInitialized;
    final screen = MediaQuery.sizeOf(context);
    final maxVideoHeight =
        (screen.height -
                MediaQuery.paddingOf(context).vertical -
                kToolbarHeight -
                100)
            .clamp(160.0, 360.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : screen.width - 48;
        final aspect = initialized
            ? controller.value.aspectRatio.clamp(0.75, 2.0)
            : 16 / 9;
        final videoHeight = (width / aspect).clamp(120.0, maxVideoHeight);

        return Card(
          margin: const EdgeInsets.all(8),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: width,
                  height: videoHeight,
                  child: initialized
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: SizedBox(
                              width: 280,
                              height: 400,
                              child: VideoPlayer(controller),
                            ),
                          ),
                        )
                      : const Center(child: CircularProgressIndicator()),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: initialized
                      ? () {
                          setState(() {
                            controller.value.isPlaying
                                ? controller.pause()
                                : controller.play();
                          });
                        }
                      : null,
                  child: Text(
                    initialized && controller.value.isPlaying
                        ? "Pause"
                        : "Play",
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class VideoPage extends StatelessWidget {
  const VideoPage({super.key});

  static const _videos = [
    "assets/videos/Sea-sshor.mp4",
    "assets/videos/paris.mp4",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Videos"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final sideBySide = constraints.maxWidth >= 640;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: sideBySide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < _videos.length; i++) ...[
                          if (i > 0) const SizedBox(width: 12),
                          Expanded(
                            child: VideoWidgetScreen(videoPath: _videos[i]),
                          ),
                        ],
                      ],
                    )
                  : Column(
                      children: [
                        for (final path in _videos)
                          VideoWidgetScreen(videoPath: path),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}

//calculator
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String output = "0";
  double firstNumber = 0;
  String operator = "";

  void buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        output = "0";
        firstNumber = 0;
        operator = "";
      } else if (value == "+" || value == "-" || value == "*" || value == "/") {
        firstNumber = double.parse(output);
        operator = value;

        output = "0";
      } else if (value == "=") {
        double secondNum = double.parse(output);
        double result = 0;

        if (operator == "+") {
          result = firstNumber + secondNum;
        } else if (operator == "-") {
          result = firstNumber - secondNum;
        } else if (operator == "*") {
          result = firstNumber * secondNum;
        } else if (operator == "/") {
          result = firstNumber / secondNum;
        }

        output = result.toString();
      } else {
        if (output == "0") {
          output = value;
        } else {
          output += value;
        }
      }
    });
  }

  Widget calButton(String text) {
    return SizedBox(
      width: 1.8,
      height: 2.0,
      child: ElevatedButton(
        onPressed: () {
          buttonPressed(text);
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Text(text, style: const TextStyle(fontSize: 28)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),
      body: Column(
        children: [
          Container(
            width: 400,
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),

            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              output,
              textAlign: TextAlign.right,

              style: const TextStyle(
                fontSize: 36,
                color: Colors.white24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Center(
                child: SizedBox(
                  width: 400,
                  child: GridView.count(
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    crossAxisCount: 4,
                    childAspectRatio: 1.2,
                    children: [
                      calButton("7"),
                      calButton("8"),
                      calButton("9"),
                      calButton("/"),

                      calButton("4"),
                      calButton("5"),
                      calButton("6"),
                      calButton("*"),

                      calButton("1"),
                      calButton("2"),
                      calButton("3"),
                      calButton("-"),
                      calButton("C"),

                      calButton("0"),
                      calButton("="),
                      calButton("+"),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//gradecalculator
class GradeCalculator extends StatefulWidget {
  const GradeCalculator({super.key});

  @override
  State<GradeCalculator> createState() => _GradeCalculatorPageState();
}

class _GradeCalculatorPageState extends State<GradeCalculator> {
  final englishController = TextEditingController();
  final mathController = TextEditingController();
  final scienceController = TextEditingController();
  final computerController = TextEditingController();
  final sstController = TextEditingController();

  double totalMarks = 0;
  double percentage = 0;
  String grade = "";

  void calculatorResult() {
    double english = double.tryParse(englishController.text) ?? 0;
    double math = double.tryParse(mathController.text) ?? 0;
    double science = double.tryParse(scienceController.text) ?? 0;
    double computer = double.tryParse(computerController.text) ?? 0;
    double sst = double.tryParse(sstController.text) ?? 0;

    setState(() {
      totalMarks = english + math + science + computer + sst;
      percentage = totalMarks / 5;

      if (percentage >= 90) {
        grade = "A+";
      } else if (percentage >= 80) {
        grade = "A";
      } else if (percentage >= 70) {
        grade = "B";
      } else if (percentage >= 55) {
        grade = "C";
      } else if (percentage >= 40) {
        grade = "D";
      } else {
        grade = "Fail";
      }
    });
  }

  Widget marksField(String subject, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: subject,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Marks & grade Calculator"),
        backgroundColor: Color.fromARGB(255, 91, 190, 139),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                "This is day - 4 of creating new screen",
                style: TextStyle(fontSize: 14, color: Colors.purple),
              ),
              marksField("English", englishController),
              marksField("maths", mathController),
              marksField("science", scienceController),
              marksField("Computer", computerController),
              marksField("SST", sstController),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: calculatorResult,
                    child: const Text("Calculate"),
                  ),

                  const SizedBox(width: 15),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        englishController.clear();
                        mathController.clear();
                        scienceController.clear();
                        computerController.clear();
                        sstController.clear();

                        totalMarks = 0;
                        percentage = 0;
                        grade = "";
                      });
                    },
                    child: const Text("Clear"),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              Container(
                width: 300,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      "Total: ${totalMarks.toStringAsFixed(0)}",
                      style: const TextStyle(fontSize: 20),
                    ),

                    Text(
                      "Percentage: ${percentage.toStringAsFixed(2)}%",
                      style: const TextStyle(fontSize: 20),
                    ),

                    Text(
                      "Grade: $grade",
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//leap year
class LeapYearPage extends StatefulWidget {
  const LeapYearPage({super.key});

  @override
  State<LeapYearPage> createState() => _LeapYearPageState();
}

class _LeapYearPageState extends State<LeapYearPage> {
  final yearController = TextEditingController();

  String result = "";
  void checkLeapYear() {
    int year = int.tryParse(yearController.text) ?? 0;

    setState(() {
      if ((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)) {
        result = "$year - Leap Year";
      } else {
        result = "$year - not a Leap Year";
      }
    });
  }

  void clearData() {
    setState(() {
      yearController.clear();
      result = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Leap Year Calender"),
        backgroundColor: const Color.fromARGB(255, 91, 190, 139),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: yearController,
              keyboardType: TextInputType.number,

              decoration: InputDecoration(
                labelText: "Enter Year",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: checkLeapYear,
                  child: const Text("Check"),
                ),

                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: clearData,
                  child: const Text("Clear"),
                ),
              ],
            ),
            const SizedBox(height: 30),
            if (result.isNotEmpty)
              Container(
                width: 300,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 243, 243, 32),
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Text(
                  result,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
