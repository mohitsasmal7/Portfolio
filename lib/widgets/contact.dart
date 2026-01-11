import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactMeSection extends StatelessWidget {
  final String instagramUrl;
  final String linkedinUrl;
  final String githubUrl;
  final String email;

   const ContactMeSection({
    super.key,
    required this.instagramUrl,
    required this.linkedinUrl,
    required this.githubUrl,
    required this.email,
  });

  // Function to launch URLs
  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Title
          const Text(
            'Contact Me',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 16),
          
          // Subtitle
          Text(
            'Feel free to reach out anytime — I\'d love to connect!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 40),

          // Buttons
          Wrap(
            spacing: 16.0,
            runSpacing: 16.0,
            alignment: WrapAlignment.center,
            children: [
              _SocialButton(
                name: 'Instagram',
                icon: FontAwesomeIcons.instagram,
                onTap: () => _launchURL("instagram.com/mohitsasmal1"),
              ),
              _SocialButton(
                name: 'LinkedIn',
                icon: FontAwesomeIcons.linkedinIn,
                onTap: () => _launchURL("https://www.linkedin.com/in/mohitsasmal?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app"),
              ),
              _SocialButton(
                name: 'GitHub',
                icon: FontAwesomeIcons.github,
                onTap: () => _launchURL("github.com/mohitsasmal7"),
              ),
              _SocialButton(
                name: 'Email',
                icon: Icons.email_outlined,
                onTap: () => _launchURL('mailto: mohitsasmal@outlook.in'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Private helper widget - only used inside this file
class _SocialButton extends StatefulWidget {
  final String name;
  final IconData icon;
  final VoidCallback onTap;

  const _SocialButton({
    required this.name,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 255, 233, 106),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, color: Colors.black, size: 22),
              const SizedBox(width: 12),
              Text(
                widget.name,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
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