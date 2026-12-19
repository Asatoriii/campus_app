import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../main.dart';

// Store the signed-up student's name.
String signedUpName = '';

// Course model
class Course {
  final String id;
  final String code;
  final String title;
  final String description;

  const Course({
    required this.id,
    required this.code,
    required this.title,
    required this.description,
  });
}

// Sample course records
const List<Course> courses = [
  Course(
    id: '1',
    code: 'BSIT',
    title: 'Bachelor of Science in Information Technology',
    description: 'Study computer systems, networking, programming, and information technology.',
  ),
  Course(
    id: '2',
    code: 'BSCS',
    title: 'Bachelor of Science in Computer Science',
    description: 'Study programming, algorithms, software development, and computing.',
  ),
  Course(
    id: '3',
    code: 'BSIS',
    title: 'Bachelor of Science in Information Systems',
    description: 'Study business processes, information systems, and technology management.',
  ),
  Course(
    id: '4',
    code: 'BSA',
    title: 'Bachelor of Science in Accountancy',
    description: 'Study accounting principles, auditing, and financial management.',
  ),
  Course(
    id: '5',
    code: 'BSBA',
    title: 'Bachelor of Science in Business Administration',
    description: 'Study business operations, management, and marketing.',
  ),
  Course(
    id: '6',
    code: 'BSED',
    title: 'Bachelor of Secondary Education',
    description: 'Study teaching methods, educational principles, and subject specialization.',
  ),
];

// Validators

String? requiredField(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Required';
  }
  return null;
}

String? validateEmail(String? value) {
  if (requiredField(value) != null) {
    return 'Required';
  }

  final pattern = RegExp(r'^[\w.-]+@[\w.-]+\.\w+$');

  if (!pattern.hasMatch(value!.trim())) {
    return 'Enter a valid email';
  }

  return null;
}

String? validateStudentNo(String? value) {
  if (requiredField(value) != null) {
    return 'Required';
  }

  final pattern = RegExp(r'^\d{4}-\d{5}$');

  if (!pattern.hasMatch(value!.trim())) {
    return 'Use the format 2024-12345';
  }

  return null;
}

String? validatePassword(String? value) {
  if (requiredField(value) != null) {
    return 'Required';
  }

  if (value!.length < 8) {
    return 'At least 8 characters';
  }

  return null;
}

String? validateConfirmPassword(
    String? value, String password) {

  if (requiredField(value) != null) {
    return 'Required';
  }

  if (value != password) {
    return 'Passwords do not match';
  }

  return null;
}


class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    // Simulate saving the account.
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    signedUpName = _nameController.text.trim();

    messengerKey.currentState?.showSnackBar(
      const SnackBar(
        content: Text('Account created'),
      ),
    );

    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus App Registration'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              const Icon(
                Icons.school,
                size: 70,
                color: Colors.indigo,
              ),

              const SizedBox(height: 15),

              const Text(
                'Create Your Account',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              // Full Name
              TextFormField(
                controller: _nameController,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                validator: requiredField,
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).nextFocus(),
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              // Email
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                validator: validateEmail,
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).nextFocus(),
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              // Student Number
              TextFormField(
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                validator: validateStudentNo,
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).nextFocus(),
                decoration: const InputDecoration(
                  labelText: 'Student Number',
                  hintText: '2024-12345',
                  prefixIcon: Icon(Icons.badge),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              // Password
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                keyboardType: TextInputType.visiblePassword,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                validator: validatePassword,
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).nextFocus(),
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              // Confirm Password
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: true,
                keyboardType: TextInputType.visiblePassword,
                textInputAction: TextInputAction.done,
                validator: (value) =>
                    validateConfirmPassword(
                      value,
                      _passwordController.text,
                    ),
                onFieldSubmitted: (_) => _submit(),
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                  prefixIcon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 25),

              // Submit Button
              ElevatedButton(
                onPressed: _isSaving ? null : _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                ),

                child: _isSaving
                    ? const CircularProgressIndicator()
                    : const Text('Create Account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    CoursesTab(),
    SearchTab(),
    ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus App'),
        centerTitle: true,
      ),

      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,

        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Courses',
          ),

          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}


class CoursesTab extends StatelessWidget {
  const CoursesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: courses.length,

      itemBuilder: (context, index) {
        final course = courses[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),

          child: ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.school),
            ),

            title: Text(
              course.code,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            subtitle: Text(course.title),

            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
            ),

            onTap: () {
              context.push('/courses/${course.id}');
            },
          ),
        );
      },
    );
  }
}


class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search,
            size: 70,
            color: Colors.indigo,
          ),

          SizedBox(height: 15),

          Text(
            'Search Courses',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            'Course search coming soon!',
          ),
        ],
      ),
    );
  }
}


class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  Future<void> _signOut(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text('Sign Out'),

          content: const Text(
            'Are you sure you want to sign out?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Sign Out'),
            ),
          ],
        );
      },
    );

    if (result == true && context.mounted) {
      signedUpName = '';
      context.go('/signup');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          const CircleAvatar(
            radius: 45,
            child: Icon(
              Icons.person,
              size: 50,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            signedUpName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Text('Campus Student'),

          const SizedBox(height: 25),

          ElevatedButton.icon(
            onPressed: () => _signOut(context),

            icon: const Icon(Icons.logout),

            label: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}


class CourseDetailPage extends StatelessWidget {
  final String id;

  const CourseDetailPage({
    super.key,
    required this.id,
  });

  Future<void> _enroll(BuildContext context, Course course) async {
    final result = await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text('Confirm Enrollment'),

          content: Text(
            'Do you want to enroll in ${course.code}?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );

    if (result == true && context.mounted) {
      messengerKey.currentState?.showSnackBar(
        SnackBar(
          content: Text('Enrolled in ${course.code}.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Find the course using its ID.
    final matchingCourses = courses.where(
      (course) => course.id == id,
    );

    final course = matchingCourses.isEmpty
        ? null
        : matchingCourses.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Details'),
      ),

      body: course == null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 60,
                    color: Colors.red,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Course not found',
                    style: TextStyle(fontSize: 20),
                  ),

                  const SizedBox(height: 15),

                  ElevatedButton(
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/');
                      }
                    },
                    child: const Text('Back to Courses'),
                  ),
                ],
              ),
            )

          : Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Icon(
                    Icons.school,
                    size: 70,
                    color: Colors.indigo,
                  ),

                  const SizedBox(height: 20),

                  Text(
                    course.code,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    course.title,
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(course.description),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      onPressed: () => _enroll(context, course),

                      icon: const Icon(Icons.check_circle),

                      label: const Text('Enroll'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
