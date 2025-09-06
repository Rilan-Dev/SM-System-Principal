import 'package:flutter/material.dart';
import 'package:principal_edusync/Views/Home/widgets/alert_banner.dart';
import 'package:principal_edusync/Views/Home/widgets/quick_action_button.dart';
import 'package:principal_edusync/Views/Home/widgets/recent_activity_item.dart';
import 'package:principal_edusync/Views/Home/widgets/stats_card.dart';
import 'package:principal_edusync/providers/dashboard_provider.dart';
import 'package:principal_edusync/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late DashboardViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<DashboardViewModel>(context, listen: false);
    _viewModel.loadDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    final screenWidth = MediaQuery.of(context).size.width;
    final isLargeScreen = screenWidth > 600;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Consumer<DashboardViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Loading dashboard...'),
                ],
              ),
            );
          }

          if (viewModel.error.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${viewModel.error}',
                    style: TextStyle(color: Colors.red[700]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _viewModel.loadDashboardData,
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => _viewModel.loadDashboardData(),
            child: CustomScrollView(
              slivers: [
                /// Enhanced Modern SliverAppBar with User Details
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 280, // Increased height for better visual
                  backgroundColor: Colors.transparent,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue[800]!, Colors.blue[600]!],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: 100, left: 24, right: 24, bottom: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // User Avatar and Basic Info
                            Row(
                              children: [
                                // User Avatar with gradient border
                                Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.white.withOpacity(0.8),
                                        Colors.white.withOpacity(0.3)
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: CircleAvatar(
                                    radius: 40,
                                    backgroundColor: Colors.white,
                                    child: Text(
                                      _getUserInitials(user?.fullName ?? user?.fullName ?? ''),
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        user?.fullName ?? user?.fullName ?? 'Principal',
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: Text(
                                          user != null ? 'PRINCIPAL' : user?.role?.toUpperCase() ?? 'USER',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      // if (user?.phoneNumber != null)
                                      //   Row(
                                      //     children: [
                                      //       Icon(Icons.phone, size: 16, color: Colors.white.withOpacity(0.8)),
                                      //       const SizedBox(width: 6),
                                      //       Text(
                                      //         user!.phoneNumber,
                                      //         style: TextStyle(
                                      //           color: Colors.white.withOpacity(0.9),
                                      //           fontSize: 14,
                                      //         ),
                                      //       ),
                                      //     ],
                                      //   ),
                                      if (user?.email != null)
                                        Row(
                                          children: [
                                            Icon(Icons.email, size: 16, color: Colors.white.withOpacity(0.8)),
                                            const SizedBox(width: 6),
                                            Text(
                                              user!.email!,
                                              style: TextStyle(
                                                color: Colors.white.withOpacity(0.9),
                                                fontSize: 14,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            // Welcome Message
                            Text(
                              'Welcome back! Here\'s today\'s overview',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 16,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  actions: [
                    // Notification Icon
                    IconButton(
                      icon: Badge(
                        label: viewModel.alerts.isNotEmpty
                            ? Text(viewModel.alerts.length.toString())
                            : null,
                        child: const Icon(Icons.notifications, color: Colors.white),
                      ),
                      onPressed: () {
                        // Handle notifications
                      },
                    ),
                    // Logout Button
                    IconButton(
                      icon: const Icon(Icons.logout, color: Colors.white),
                      onPressed: () async {
                        await authProvider.logout();
                        if (!mounted) return;
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                    ),
                  ],
                ),

                /// Dashboard Content
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Alerts Section
                        if (viewModel.alerts.isNotEmpty)
                          Column(
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.warning_amber, size: 20, color: Colors.orange),
                                  SizedBox(width: 8),
                                  Text(
                                    'Important Alerts',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.orange,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ...viewModel.alerts.map((alert) => AlertBanner(alert: alert)).toList(),
                              const SizedBox(height: 24),
                            ],
                          ),

                        // Stats Cards Section
                        Text(
                          'School Overview',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 16),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            int crossAxisCount = 2;
                            if (constraints.maxWidth > 900) crossAxisCount = 4;
                            else if (constraints.maxWidth > 600) crossAxisCount = 3;

                            return GridView.count(
                              crossAxisCount: crossAxisCount,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 1.1,
                              children: [
                                StatsCard(
                                  title: 'Students',
                                  value: viewModel.dashboardData.totalStudents.toString(),
                                  icon: Icons.people_alt_rounded,
                                  color: Colors.blue,
                                  subtitle: 'Total enrolled',
                                ),
                                StatsCard(
                                  title: 'Teachers',
                                  value: viewModel.dashboardData.totalTeachers.toString(),
                                  icon: Icons.school_rounded,
                                  color: Colors.green,
                                  subtitle: 'Teaching staff',
                                ),
                                StatsCard(
                                  title: 'Classes',
                                  value: viewModel.dashboardData.totalClasses.toString(),
                                  icon: Icons.class_rounded,
                                  color: Colors.purple,
                                  subtitle: 'Active classes',
                                ),
                                StatsCard(
                                  title: 'Attendance',
                                  value: '${viewModel.dashboardData.attendancePercentage}%',
                                  icon: Icons.check_circle_rounded,
                                  color: viewModel.dashboardData.attendancePercentage >= 80
                                      ? Colors.green
                                      : Colors.orange,
                                  subtitle: 'Today\'s rate',
                                ),
                              ],
                            );
                          },
                        ),

                        const SizedBox(height: 32),

                        // Quick Actions Section
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Quick Actions',
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[800],
                              ),
                            ),
                            Icon(Icons.flash_on, color: Colors.amber[600]),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          alignment: WrapAlignment.spaceEvenly,
                          children: [
                            QuickActionButton(
                              title: 'Reports',
                              icon: Icons.bar_chart_rounded,
                              onTap: () => Navigator.pushNamed(context, '/reports'),
                              color: Colors.blue,
                              description: 'View analytics',
                            ),
                            QuickActionButton(
                              title: 'Attendance',
                              icon: Icons.assignment_turned_in_rounded,
                              onTap: () => Navigator.pushNamed(context, '/attendance'),
                              color: Colors.green,
                              description: 'Track presence',
                            ),
                            QuickActionButton(
                              title: 'Students',
                              icon: Icons.people_alt_rounded,
                              onTap: () => Navigator.pushNamed(context, '/students'),
                              color: Colors.purple,
                              description: 'Manage students',
                            ),
                            QuickActionButton(
                              title: 'Teachers',
                              icon: Icons.school_rounded,
                              onTap: () => Navigator.pushNamed(context, '/teachers'),
                              color: Colors.orange,
                              description: 'Staff management',
                            ),
                            QuickActionButton(
                              title: 'Messages',
                              icon: Icons.message_rounded,
                              onTap: () => Navigator.pushNamed(context, '/messages'),
                              color: Colors.red,
                              description: 'Communicate',
                            ),
                            QuickActionButton(
                              title: 'Settings',
                              icon: Icons.settings_rounded,
                              onTap: () => Navigator.pushNamed(context, '/settings'),
                              color: Colors.teal,
                              description: 'Preferences',
                            ),
                          ],
                        ),

                        const SizedBox(height: 32),

                        // Recent Activities Section
                        Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Recent Activities',
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Badge(
                                      label: Text(viewModel.recentActivities.length.toString()),
                                      backgroundColor: Theme.of(context).primaryColor,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                if (viewModel.recentActivities.isNotEmpty)
                                  ...viewModel.recentActivities.map((activity) => Column(
                                    children: [
                                      RecentActivityItem(activity: activity),
                                      if (viewModel.recentActivities.indexOf(activity) !=
                                          viewModel.recentActivities.length - 1)
                                        const Divider(height: 24),
                                    ],
                                  )).toList()
                                else
                                  Column(
                                    children: [
                                      Icon(
                                        Icons.timeline_rounded,
                                        size: 64,
                                        color: Colors.grey[300],
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        'No recent activities',
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Activities will appear here as they occur',
                                        style: TextStyle(
                                          color: Colors.grey[500],
                                          fontSize: 14,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _getUserInitials(String fullName) {
    if (fullName.isEmpty) return '?';
    final names = fullName.split(' ');
    if (names.length == 1) return names[0][0].toUpperCase();
    return '${names[0][0]}${names[names.length - 1][0]}'.toUpperCase();
  }
}