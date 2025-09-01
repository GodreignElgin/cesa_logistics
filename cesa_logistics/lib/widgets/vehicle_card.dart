import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../models/vehicle_data.dart';

class VehicleCard extends StatelessWidget {
  final VehicleData vehicleData;

  const VehicleCard({Key? key, required this.vehicleData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '${vehicleData.speed} ',
                  style: AppTheme.headerStyle,
                ),
                Text(
                  'Kmph',
                  style: AppTheme.subHeaderStyle,
                ),
                const Spacer(),
                Text(
                  vehicleData.vehicleNumber,
                  style: AppTheme.headerStyle,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              vehicleData.timestamp,
              style: AppTheme.subHeaderStyle,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                vehicleData.location,
                style: AppTheme.locationStyle,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  '${vehicleData.distanceToday} Today',
                  style: AppTheme.subHeaderStyle,
                ),
                const Text(' | '),
                Text(
                  vehicleData.stoppedTime,
                  style: AppTheme.subHeaderStyle,
                ),
              ],
            ),
            const Divider(height: 32),
            Row(
              children: [
                const Icon(Icons.speed, color: Colors.red, size: 20),
                const SizedBox(width: 8),
                Text(
                  'FAST Tag Balance: ₹${vehicleData.fastTagBalance}',
                  style: AppTheme.balanceStyle,
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: const Text('Recharge'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(Icons.play_arrow, 'Play Route'),
                _buildActionButton(Icons.route, 'Route History'),
                _buildActionButton(Icons.share, 'Share'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.primaryColor),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.secondaryTextColor,
          ),
        ),
      ],
    );
  }
}