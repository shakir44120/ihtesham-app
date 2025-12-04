import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (!mounted) return;

      if (image == null) {
        final label = source == ImageSource.camera ? 'camera' : 'gallery';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('No $label image selected.')));
        return;
      }

      final label = source == ImageSource.camera ? 'Captured' : 'Selected';
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('$label image: ${image.name}')));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Image error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final actions = [
      _HomeAction(
        label: 'Live',
        icon: Icons.camera_alt_rounded,
        onTap: () => _pickImage(ImageSource.camera),
      ),
      _HomeAction(
        label: 'Pic',
        icon: Icons.photo_library_outlined,
        onTap: () => _pickImage(ImageSource.gallery),
      ),
      _HomeAction(label: 'Video', icon: Icons.videocam_outlined, onTap: () {}),
      _HomeAction(label: 'Learn', icon: Icons.menu_book_outlined, onTap: () {}),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Sign to Text'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.builder(
          itemCount: actions.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            final action = actions[index];
            return _ActionButton(
              label: action.label,
              icon: action.icon,
              onTap: action.onTap,
            );
          },
        ),
      ),
    );
  }
}

class _HomeAction {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  _HomeAction({required this.label, required this.icon, required this.onTap});
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      elevation: 4,
      shadowColor: Colors.black12,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.black12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Theme.of(context).primaryColor),
              const SizedBox(height: 12),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
