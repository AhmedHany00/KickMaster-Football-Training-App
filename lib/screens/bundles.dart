import 'package:flutter/material.dart';
import 'package:flutter_application_1/main.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/view_models/skills_view_model.dart';
import 'package:flutter_application_1/screens/map_screen.dart';

class BundlesScreen extends StatelessWidget {
  const BundlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SkillsViewModel>(
      builder: (context, skillsViewModel, child) {
        return Scaffold(
          backgroundColor: const Color(0xFFF9FAFB),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Custom Header
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
                  decoration: const BoxDecoration(
                    color: Color(0xFF00A859),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MyHomePage(),
                                ),
                                (route) => false,
                              );
                            },
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 15),
                          const Text(
                            'Training Bundles',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Pick a ready-made advanced program or continue what you started future hero.',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Grind of Bundles
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.8,
                        children: [
                          _buildBundleCard(
                            context,
                            'Italian Defending',
                            'Master the art of tactical awareness.',
                            Icons.shield_outlined,
                            Colors.blue,
                            const Color(0xFFE3F2FD),
                            skillsViewModel,
                          ),
                          _buildBundleCard(
                            context,
                            'Midfield Maestro',
                            'Enhance passing precision and vision.',
                            Icons.sports_soccer,
                            Colors.deepPurple,
                            const Color(0xFFEDE7F6),
                            skillsViewModel,
                          ),
                          _buildBundleCard(
                            context,
                            'Sniper Shooter',
                            'Build elite shooting power and accuracy.',
                            Icons.track_changes,
                            Colors.red,
                            const Color(0xFFFFEBEE),
                            skillsViewModel,
                          ),
                          _buildBundleCard(
                            context,
                            'Rapid Winger',
                            'Improve sprint bursts and agility.',
                            Icons.flash_on,
                            Colors.amber,
                            const Color(0xFFFFF8E1),
                            skillsViewModel,
                          ),
                          _buildBundleCard(
                            context,
                            'Ball Artist',
                            'Refine dribbling finesse and close control.',
                            Icons.auto_awesome,
                            Colors.green,
                            const Color(0xFFE8F5E9),
                            skillsViewModel,
                          ),
                          _buildBundleCard(
                            context,
                            'Goalkeeper Fortress',
                            'Boost reflexes, diving, and positioning.',
                            Icons.back_hand,
                            Colors.brown,
                            const Color(0xFFEFEBE9),
                            skillsViewModel,
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),
                      const Text(
                        'Upcoming sessions',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),

                      _buildSessionCard(
                        context,
                        'Power Shooting – Day 4',
                        'Nov 14, 4:00 PM',
                        'Main field',
                      ),
                      _buildSessionCard(
                        context,
                        'Midfielder Mastery – Day 2',
                        'Nov 15, 5:30 PM',
                        'Training zone',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBundleCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color iconColor,
    Color bgColor,
    SkillsViewModel viewModel,
  ) {
    bool isOwned = viewModel.filters.contains(title);

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: GestureDetector(
              onTap:
                  isOwned
                      ? null
                      : () {
                        showDialog(
                          context: context,
                          builder:
                              (context) => AlertDialog(
                                title: Text('Purchase $title'),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Bundle: $title'),
                                    const SizedBox(height: 10),
                                    const Text('Price: \$19.99'),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Cancel'),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      viewModel.addBundle(title);
                                      Navigator.pop(context);
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Successfully joined $title! Check Skills page.',
                                          ),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF00A859),
                                    ),
                                    child: const Text(
                                      'Confirm Payment',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                        );
                      },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isOwned ? Colors.grey : const Color(0xFF00A859),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isOwned ? 'Owned' : 'Join',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSessionCard(
    BuildContext context,
    String title,
    String time,
    String location,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.access_time, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    time,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                location,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MapScreen()),
              );
            },
            child: const Text(
              'View',
              style: TextStyle(
                color: Color(0xFF00A859),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
