import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../services/auth_simple_service.dart';

class LoginRegisterScreen extends StatefulWidget {
  const LoginRegisterScreen({super.key});

  @override
  State<LoginRegisterScreen> createState() => _LoginRegisterScreenState();
}

class _LoginRegisterScreenState extends State<LoginRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _emNameCtrl = TextEditingController();
  final _emPhoneCtrl = TextEditingController();
  bool _isSubmitting = false;
  String? _qrContent;
  bool _isLogin = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _emNameCtrl.dispose();
    _emPhoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    try {
      final data = await SimpleAuthService.register(
        name: _nameCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        emergencyName: _emNameCtrl.text.trim(),
        emergencyPhone: _emPhoneCtrl.text.trim(),
        password: _passwordCtrl.text.trim(),
      );
      setState(() => _qrContent = data['qr_content'] as String?);
      if (mounted) Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      _showError(e.toString());
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _login() async {
    if (_phoneCtrl.text.trim().isEmpty) {
      _showError('Enter phone number');
      return;
    }
    setState(() => _isSubmitting = true);
    try {
      final data = await SimpleAuthService.login(
        phone: _phoneCtrl.text.trim(),
        password: _passwordCtrl.text.trim(),
      );
      setState(() => _qrContent = data['qr_content'] as String?);
      if (mounted) Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      _showError(e.toString());
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register / Login')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ChoiceChip(
                    label: const Text('Register'),
                    selected: !_isLogin,
                    onSelected: (v) => setState(() => _isLogin = false),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Login'),
                    selected: _isLogin,
                    onSelected: (v) => setState(() => _isLogin = true),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(_isLogin ? 'Login' : 'Your Details', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 12),
              if (!_isLogin)
                TextFormField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(labelText: 'Full Name'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneCtrl,
                decoration: const InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _passwordCtrl,
                decoration: const InputDecoration(labelText: 'Password (optional for register)'),
                obscureText: true,
                validator: (v) => _isLogin && (v == null || v.isEmpty) ? 'Password required' : null,
              ),
              const SizedBox(height: 24),
              if (!_isLogin) ...[
                Text('Primary Emergency Contact', style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _emNameCtrl,
                  decoration: const InputDecoration(labelText: 'Contact Name'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _emPhoneCtrl,
                  decoration: const InputDecoration(labelText: 'Contact Phone Number'),
                  keyboardType: TextInputType.phone,
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
              ],
              const SizedBox(height: 24),
              Row(
                children: [
                  if (!_isLogin)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _register,
                        child: _isSubmitting ? const CircularProgressIndicator() : const Text('Register'),
                      ),
                    ),
                  if (!_isLogin) const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isSubmitting ? null : _login,
                      child: Text(_isLogin ? 'Login' : 'Login with Phone'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (_qrContent != null) ...[
                Text('Your QR', style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 12),
                Center(
                  child: QrImageView(
                    data: _qrContent!,
                    size: 180,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}


