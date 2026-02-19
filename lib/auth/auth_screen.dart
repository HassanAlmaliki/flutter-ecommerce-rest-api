
import 'package:ecommerce/constants/app_strings.dart';
import 'package:ecommerce/screens/main_app_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../constants/app_colors.dart';
import '../../services/auth_service.dart';

enum AuthMode { login, register }

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  AuthMode _authMode = AuthMode.login;
  final GlobalKey<FormState> _formKey = GlobalKey();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _loading = false;

  void _switchAuthMode() {
    setState(() {
      _authMode = _authMode == AuthMode.login ? AuthMode.register : AuthMode.login;
      _formKey.currentState?.reset();
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    setState(() => _loading = true);

    try {
      Map<String, dynamic> data;

      if (_authMode == AuthMode.login) {
        data = await AuthService.login(
          email: _emailController.text,
          password: _passwordController.text,
        );
      } else {
        data = await AuthService.register(
          name: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
          passwordConfirmation: _confirmPasswordController.text,
        );
      }

      if (data["status"] == true ||
          data["success"] == true ||
          data["message"]?.toString().contains("نجاح") == true ||
          data["token"] != null) {
        print("Login response: $data");



        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("تم تسجيل الدخول بنجاح")),
        );

          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const MainAppScreen()),
                (route) => false, // يمسح كل الصفحات السابقة
          );
      }

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("فشل الاتصال بالسيرفر: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              const SizedBox(height: 40),
              Card(
                elevation: 0,
                color: AppColors.bg,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: _buildFormFields(context),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _buildAuthToggleLink(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.shopping_cart, size: 40, color: AppColors.background),
        ),
        const SizedBox(height: 16),
        Text(
          _authMode == AuthMode.login ? AppStrings.loginTitle : AppStrings.registerTitle,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          _authMode == AuthMode.login ? 'أهلاً بعودتك إلى متجرنا' : 'انضم إلى متجرنا اليوم',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  List<Widget> _buildFormFields(BuildContext context) {
    return [
      if (_authMode == AuthMode.register)
        _buildTextField(
          context,
          label: AppStrings.fullNameHint,
          icon: Icons.person,
          controller: _nameController,
          validator: (value) => value!.isEmpty ? 'الرجاء إدخال الاسم كاملاً.' : null,
        ),
      if (_authMode == AuthMode.register) const SizedBox(height: 20),
      _buildTextField(
        context,
        label: AppStrings.emailHint,
        icon: Icons.email,
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        validator: (value) => (value!.isEmpty || !value.contains('@')) ? 'الرجاء إدخال بريد إلكتروني صالح.' : null,
      ),
      const SizedBox(height: 20),
      _buildTextField(
        context,
        label: AppStrings.passwordHint,
        icon: Icons.lock,
        obscureText: true,
        controller: _passwordController,
        validator: (value) => (value!.isEmpty || value.length < 6) ? 'يجب أن تكون كلمة المرور 6 أحرف على الأقل.' : null,
      ),
      const SizedBox(height: 20),
      if (_authMode == AuthMode.register)
        _buildTextField(
          context,
          label: AppStrings.confirmPasswordHint,
          icon: Icons.lock_reset,
          obscureText: true,
          controller: _confirmPasswordController,
          validator: (value) => value != _passwordController.text ? 'كلمة المرور غير متطابقة.' : null,
        ),
      if (_authMode == AuthMode.register) const SizedBox(height: 30),
      if (_authMode == AuthMode.login)
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () {},
            child: const Text(
              AppStrings.forgotPassword,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
        ),
      if (_authMode == AuthMode.login) const SizedBox(height: 10),
      SizedBox(
        height: 50,
        child: ElevatedButton(
          onPressed: _loading ? null : _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.background,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: _loading
              ? const CircularProgressIndicator(color: Colors.white)
              : Text(
            _authMode == AuthMode.login ? AppStrings.loginTitle : AppStrings.registerTitle,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Tajawal'),
          ),
        ),
      ),
    ];
  }

  Widget _buildTextField(
      BuildContext context, {
        required String label,
        required IconData icon,
        TextInputType keyboardType = TextInputType.text,
        bool obscureText = false,
        String? Function(String?)? validator,
        TextEditingController? controller,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textPrimary),
          textAlign: TextAlign.right,
        ),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textAlign: TextAlign.right,
          decoration: InputDecoration(
            hintText: 'أدخل $label',
            hintStyle: TextStyle(color: AppColors.textSecondary.withOpacity(0.5)),
            fillColor: AppColors.cardBackground.withOpacity(0.5),
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildAuthToggleLink(BuildContext context) {
    final String prompt = _authMode == AuthMode.login ? AppStrings.noAccount : AppStrings.haveAccount;
    final String action = _authMode == AuthMode.login ? AppStrings.registerTitle : AppStrings.loginTitle;

    return Center(
      child: TextButton(
        onPressed: _switchAuthMode,
        child: RichText(
          text: TextSpan(
            text: '$prompt؟ ',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            children: [
              TextSpan(
                text: action,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
