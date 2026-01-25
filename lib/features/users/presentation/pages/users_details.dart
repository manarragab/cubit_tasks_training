import 'package:flutter/material.dart';
import 'package:flutter_app/features/users/domain/entities/users.dart';

class UsersDetails extends StatelessWidget {
  final Users user;

  const UsersDetails({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildItem(
                  icon: Icons.person,
                  label: 'Name',
                  value:
                      '${user.name?.firstname ?? ''} ${user.name?.lastname ?? ''}',
                ),
                const Divider(),
                _buildItem(
                  icon: Icons.email,
                  label: 'Email',
                  value: user.email ?? '',
                ),
                const Divider(),
                _buildItem(
                  icon: Icons.phone,
                  label: 'Phone',
                  value: user.phone ?? '',
                ),
                const Divider( ),
                _buildItem(
                  icon: Icons.location_city,
                  label: 'City',
                  value: user.address?.city ?? '',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Icon(icon, size: 24, color: Colors.deepPurple),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
