import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../auth/auth_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final String userName = " Hassan Almaliki";
  final String userEmail = "hassan2026@gmail.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.profile),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[

              _buildProfileHeader(context),

              const SizedBox(height: 16),


              _buildEditProfileButton(context),

              const SizedBox(height: 30),


              _ProfileOptionTile(
                title: 'طلباتي',
                icon: Icons.inventory_2_outlined,
                onTap: () {},
              ),
              _ProfileOptionTile(
                title: 'عناويني',
                icon: Icons.location_on_outlined,
                onTap: () {},
              ),
              _ProfileOptionTile(
                title: 'وسائل الدفع',
                icon: Icons.payment_outlined,
                onTap: () {},
              ),
              _ProfileOptionTile(
                title: 'المفضلة',
                icon: Icons.favorite_border,
                onTap: () {},
                showDivider: false,
              ),

              const SizedBox(height: 20),

              // زر تسجيل الخروج
              _buildLogoutButton(context),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.primary,
              child: Text(
                userName[0].toUpperCase() + userName.split(' ')[1][0].toUpperCase(),
                style: const TextStyle(fontSize: 24, color: AppColors.background, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              userName,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              userEmail,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditProfileButton(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 40,
        child: OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.edit_outlined, size: 18),
          label: const Text('تعديل الملف الشخصي', style: TextStyle(fontWeight: FontWeight.bold)),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: const BorderSide(color: AppColors.primary),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(horizontal: 20),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: InkWell(
        onTap: () {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const AuthScreen()),
                (route) => false,
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: AppColors.error.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Text(
                'تسجيل الخروج',
                style: TextStyle(color: AppColors.error, fontSize: 16, fontWeight: FontWeight.bold),
              ),
               SizedBox(width: 8),
              Icon(Icons.logout, color: AppColors.error, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileOptionTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final bool showDivider;
  final Color? iconColor;

  const _ProfileOptionTile({
    required this.title,
    required this.icon,
    required this.onTap,
    this.showDivider = true,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Directionality(
          textDirection: TextDirection.ltr,
          child: ListTile(
            onTap: onTap,
            contentPadding: const EdgeInsets.symmetric(horizontal: 8.0),
            title: Text(
              title,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            leading: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.textSecondary),
            trailing: Icon(icon, size: 24, color: iconColor ?? AppColors.primary),
          ),
        ),
        if (showDivider)
          const Divider(height: 1, indent: 20, endIndent: 20, color: AppColors.cardBackground),
      ],
    );
  }
}