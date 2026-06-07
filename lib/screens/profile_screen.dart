import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final name = auth.userName ?? 'User';
    final email = auth.userEmail ?? '';
    final initials =
        name.split(' ').take(2).map((e) => e[0].toUpperCase()).join();

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(children: [
            const SizedBox(height: 24),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Profile',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.white)),
            ),
            const SizedBox(height: 28),

            // Avatar
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.accent,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Text(initials,
                    style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textDark)),
              ),
            ),
            const SizedBox(height: 14),
            Text(name,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.white)),
            const SizedBox(height: 4),
            Text(email,
                style: TextStyle(fontSize: 13, color: AppTheme.textSecond)),
            const SizedBox(height: 32),

            // Info card
            _sectionCard([
              _infoRow(Icons.person_outline_rounded, 'Full Name', name),
              _divider(),
              _infoRow(Icons.email_outlined, 'Email', email),
              _divider(),
              _infoRow(Icons.verified_user_outlined, 'Role', 'Patient'),
            ]),
            const SizedBox(height: 20),

            // Settings card
            _sectionCard([
              _actionRow(context, Icons.notifications_none_rounded,
                  'Notifications', () {}),
              _divider(),
              _actionRow(
                  context, Icons.privacy_tip_outlined, 'Privacy Policy', () {}),
              _divider(),
              _actionRow(
                  context, Icons.info_outline_rounded, 'About MediAssist', () {
                showAboutDialog(
                  context: context,
                  applicationName: 'MediAssist AI',
                  applicationVersion: '1.0.0',
                  applicationLegalese:
                      '© 2024 MediAssist. For informational use only.',
                );
              }),
            ]),
            const SizedBox(height: 20),

            // Disclaimer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.urgMedium.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: AppTheme.urgMedium.withValues(alpha: 0.3)),
              ),
              child: Text(
                '⚠️ MediAssist is for informational purposes only. It does not provide medical diagnoses. Always consult a qualified doctor.',
                style: TextStyle(
                    fontSize: 12, color: AppTheme.urgMedium, height: 1.6),
              ),
            ),
            const SizedBox(height: 24),

            // Logout
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () async {
                  await auth.logout();
                  if (!context.mounted) return;
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  );
                },
                icon: const Icon(Icons.logout_rounded,
                    color: AppTheme.urgHigh, size: 20),
                label: const Text('Sign Out',
                    style: TextStyle(
                        color: AppTheme.urgHigh, fontWeight: FontWeight.w600)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppTheme.urgHigh),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ]),
        ),
      ),
    );
  }

  Widget _sectionCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.cardDark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: children),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(children: [
        Icon(icon, color: AppTheme.textSecond, size: 20),
        const SizedBox(width: 14),
        Text(label, style: TextStyle(fontSize: 13, color: AppTheme.textSecond)),
        const Spacer(),
        Text(value,
            style: const TextStyle(
                fontSize: 13,
                color: AppTheme.white,
                fontWeight: FontWeight.w500)),
      ]),
    );
  }

  Widget _actionRow(
      BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(children: [
          Icon(icon, color: AppTheme.textSecond, size: 20),
          const SizedBox(width: 14),
          Text(label,
              style: const TextStyle(fontSize: 13, color: AppTheme.white)),
          const Spacer(),
          Icon(Icons.arrow_forward_ios_rounded,
              color: AppTheme.textSecond, size: 14),
        ]),
      ),
    );
  }

  Widget _divider() => Container(
      height: 1,
      color: AppTheme.cardLight,
      margin: const EdgeInsets.symmetric(horizontal: 18));
}
