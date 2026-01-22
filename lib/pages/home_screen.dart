
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auth/pages/registration_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  User? _user;

  @override
  void initState() {
    super.initState();
    _user = FirebaseAuth.instance.currentUser;
  }

  
Future<void> _signOut() async {
  await FirebaseAuth.instance.signOut();
  if (!mounted) return;

  // Navigate to RegistrationScreen after logout
  Navigator.of(context).pushReplacement(
    MaterialPageRoute(builder: (context) => const RegistrationScreen()),
  );
}


  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ======= APP BAR (visuals only + title) =======
          SliverAppBar(
            pinned: true,
            expandedHeight: 180,
            backgroundColor: color.primary,

            // Title stays in the pinned toolbar, so no overlap
            title: Row(
              children: const [
                Icon(Icons.home_rounded, size: 22),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Home',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            // Only gradient in the flexible area (no text/chips here)
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color.primary, color.secondaryContainer],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),

          // ======= HEADER SECTION (moved out of AppBar) =======
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              decoration: BoxDecoration(
                color: color.primaryContainer.withOpacity(0.06), // subtle base
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title row with avatar icon (optional)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor: color.primaryContainer,
                        child: Icon(Icons.waving_hand, color: color.onPrimaryContainer),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // "Welcome" text
                            Text(
                              'Welcome 👋',
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                    color: Theme.of(context).brightness == Brightness.dark
                                        ? color.onSurface
                                        : color.onSurface,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            const SizedBox(height: 6),
                            // email / signed-in state
                            Text(
                              _user?.email != null
                                  ? 'Signed in as ${_user!.email}'
                                  : 'You are not signed in',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: color.onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Chips row (verification + sign out + optional image picker)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.verified_user, size: 18),
                        label: Text(
                          _user?.emailVerified == true ? 'Email verified' : 'Email not verified',
                        ),
                        onPressed: () async {
                          if (_user != null && _user!.emailVerified == false) {
                            await _user!.sendEmailVerification();
                            if (!mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Verification email sent.')),
                            );
                          }
                        },
                        backgroundColor: color.surface,
                        labelStyle: TextStyle(color: color.onSurface),
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.logout, size: 18),
                        label: const Text('Sign out'),
                        onPressed: _signOut,
                        backgroundColor: color.surface,
                        labelStyle: TextStyle(color: color.onSurface),
                      ),
                      
                      // If you later add an image picker, it can live here safely.
                    ],
                  ),
                ],
              ),
            ),
          ),

          // ======= REST OF YOUR CONTENT =======
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList.list(
              children: [
                const _SectionTitle(title: 'Quick Actions'),
                const SizedBox(height: 12),
                _ActionGrid(
                  items: [
                    _ActionItem(
                      icon: Icons.person_rounded,
                      title: 'Profile',
                      subtitle: 'View and edit your details',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Profile tapped')),
                        );
                      },
                    ),
                    _ActionItem(
                      icon: Icons.lock_rounded,
                      title: 'Security',
                      subtitle: 'Update password & 2FA',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Security tapped')),
                        );
                      },
                    ),
                    _ActionItem(
                      icon: Icons.settings_rounded,
                      title: 'Settings',
                      subtitle: 'App preferences',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Settings tapped')),
                        );
                      },
                    ),
                    _ActionItem(
                      icon: Icons.help_center_rounded,
                      title: 'Help',
                      subtitle: 'Get support & FAQs',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Help tapped')),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const _SectionTitle(title: 'Latest'),
                const SizedBox(height: 12),
                const _InfoCard(
                  title: 'Welcome to the app',
                  content:
                      "Explore the features, manage your account, and enjoy a smooth experience. We're continuously improving!",
                  icon: Icons.star_rounded,
                ),
                const SizedBox(height: 12),
                const _InfoCard(
                  title: 'Tip',
                  content:
                      'Use the quick actions above to jump straight into common tasks like editing your profile or updating security.',
                  icon: Icons.lightbulb_rounded,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: color.primary,
          ),
    );
  }
}

class _ActionGrid extends StatelessWidget {
  final List<_ActionItem> items;
  const _ActionGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 500;
    final crossAxisCount = isWide ? 4 : 2;
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) => _ActionCard(item: items[index]),
    );
  }
}

class _ActionItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  _ActionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
}

class _ActionCard extends StatelessWidget {
  final _ActionItem item;
  const _ActionCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: color.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, size: 32, color: color.primary),
              const SizedBox(height: 10),
              Text(
                item.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                item.subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: color.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;
  const _InfoCard({
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: color.surface,
        border: Border.all(color: color.outlineVariant),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.primaryContainer,
            child: Icon(icon, color: color.onPrimaryContainer),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  content,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: color.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
