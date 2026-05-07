import 'package:enayah_project/core/theme/app_colors.dart';
import 'package:enayah_project/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CustomerFormPage extends StatefulWidget {
  const CustomerFormPage({super.key});

  @override
  State<CustomerFormPage> createState() => _CustomerFormPageState();
}

class _CustomerFormPageState extends State<CustomerFormPage> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  bool loading = false;
  String? errorText;

  Future<void> saveData() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      loading = true;
      errorText = null;
    });

    try {
      final user = FirebaseAuth.instance.currentUser!;

      await FirebaseFirestore.instance
          .collection('customers')
          .doc(user.uid)
          .set({
        'name': nameCtrl.text.trim(),
        'phone': phoneCtrl.text.trim(),
        'email': user.email,
        'address': addressCtrl.text.trim(),
        'totalOrders': 0,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } catch (e) {
      setState(() {
        errorText = "حدث خطأ أثناء الحفظ";
      });
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    addressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 450),
                child: _buildForm(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Card(
      color: Colors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const CircleAvatar(
                radius: 45,
                backgroundColor: AppColors.primary,
                child: Icon(Icons.person, size: 40, color: Colors.white),
              ),
              const SizedBox(height: 15),

              const Text(
                'قم بإكمال بيانات الحساب للمتابعة:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: nameCtrl,
                textAlign: TextAlign.right,
                decoration: _inputDecoration('الاسم الكامل', Icons.person),
                validator: (v) =>
                v == null || v.isEmpty ? 'أدخل الاسم' : null,
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: phoneCtrl,
                textAlign: TextAlign.right,
                keyboardType: TextInputType.phone,
                decoration: _inputDecoration('رقم الجوال', Icons.phone),
                validator: (v) =>
                v == null || v.isEmpty ? 'أدخل رقم الجوال' : null,
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: addressCtrl,
                textAlign: TextAlign.right,
                maxLines: 2,
                decoration: _inputDecoration('العنوان', Icons.location_on),
                validator: (v) =>
                v == null || v.isEmpty ? 'أدخل العنوان' : null,
              ),

              const SizedBox(height: 12),

              if (errorText != null) ...[
                Text(
                  errorText!,
                  style: const TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 8),
              ],

              const SizedBox(height: 10),

              SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: loading ? null : saveData,
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                    'حفظ والمتابعة',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey[100],
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    );
  }
}