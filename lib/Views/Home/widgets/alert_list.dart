// widgets/dashboard/alert_list.dart
import 'package:flutter/material.dart';
import 'package:principal_edusync/models/dashboard_data_model.dart';


class AlertList extends StatelessWidget {
  final List<Alert> alerts;

  const AlertList({
    super.key,
    required this.alerts,
  });

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'info':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getAlertIcon(String iconName) {
    switch (iconName) {
      case 'alert-circle':
        return Icons.warning;
      case 'dollar-sign':
        return Icons.attach_money;
      case 'calendar':
        return Icons.calendar_today;
      case 'user-x':
        return Icons.person_off;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'System Alerts',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${alerts.length} active alerts',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: alerts.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final alert = alerts[index];
                final priorityColor = _getPriorityColor(alert.priority);

                return ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: priorityColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _getAlertIcon(alert.icon),
                      color: priorityColor,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    alert.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: priorityColor,
                    ),
                  ),
                  subtitle: Text(alert.description),
                  trailing: alert.actionUrl.isNotEmpty
                      ? IconButton(
                    icon: Icon(
                      Icons.arrow_forward,
                      color: priorityColor,
                      size: 20,
                    ),
                    onPressed: () {
                      // Handle navigation
                    },
                  )
                      : null,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}