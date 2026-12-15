
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final Function(int) onPageChanged;
  final int activeIndex;
  final bool isMobile;
  final bool transparent;

  const NavBar({
    super.key,
    required this.onPageChanged,
    required this.activeIndex,
    required this.isMobile,
    this.transparent = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: transparent
          ? Colors.transparent
          : const Color(0xFFF8F9FA),
      elevation: 0,
      leading: Builder(
        builder: (context) => Tooltip(
          message: 'Open navigation menu',
          child: IconButton(
            icon: const Icon(
              Icons.menu,
              color: Colors.black87,
              size: 26,
            ),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      title: isMobile
          ? const Text(
        'Portofolio',
        style: TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      )
          : Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _NavBarItem(
            title: 'Home',
            isActive: activeIndex == 0,
            onTap: () => onPageChanged(0),
          ),
          const SizedBox(width: 45),
          _NavBarItem(
            title: 'Works',
            isActive: activeIndex == 1,
            onTap: () => onPageChanged(1),
          ),
          const SizedBox(width: 45),
          _NavBarItem(
            title: 'Blog',
            isActive: activeIndex == 2,
            onTap: () => onPageChanged(2),
          ),
          const SizedBox(width: 45),
          _NavBarItem(
            title: 'About',
            isActive: activeIndex == 3,
            onTap: () => onPageChanged(3),
          ),
          const SizedBox(width: 45),
          _NavBarItem(
            title: 'Contact',
            isActive: activeIndex == 4,
            onTap: () => onPageChanged(4),
          ),
        ],
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(65);
}

// ================================================================
// NAVBAR ITEM
// ================================================================

class _NavBarItem extends StatefulWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<_NavBarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool showUnderline = widget.isActive || _isHovered;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: showUnderline
                    ? const Color(0xFF64FFDA)
                    : Colors.transparent,
                width: 2.5,
              ),
            ),
          ),
          child: Text(
            widget.title,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

// ================================================================
// DRAWER
// ================================================================

class MobileDrawer extends StatelessWidget {
  final Function(int) onPageChanged;
  final bool isMobile;

  const MobileDrawer({
    super.key,
    required this.onPageChanged,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 30,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // FOTO PROFIL
              Container(
                width: 145,
                height: 145,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF64FFDA),
                    width: 4,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'images/foto_profil.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFF3D2C1),
                        child: const Icon(
                          Icons.person,
                          size: 75,
                          color: Colors.black54,
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // NAMA
              const Text(
                'Helen Can',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 24),

              // SOSIAL MEDIA
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialButton(
                    imagePath: 'images/instagram.svg',
                    tooltip: 'Instagram',
                    url: 'https://www.instagram.com/',
                  ),
                  const SizedBox(width: 24),
                  _socialButton(
                    imagePath: 'images/twitter.svg',
                    tooltip: 'Twitter',
                    url: 'https://x.com/',
                  ),
                  const SizedBox(width: 24),
                  _socialButton(
                    imagePath: 'images/github.svg',
                    tooltip: 'GitHub',
                    url: 'https://github.com/',
                  ),
                ],
              ),

              // MENU MOBILE
              if (isMobile) ...[
                const SizedBox(height: 28),
                const Divider(),
                _mobileNavTile(context, 'Home', 0),
                _mobileNavTile(context, 'Works', 1),
                _mobileNavTile(context, 'Blog', 2),
                _mobileNavTile(context, 'About', 3),
                _mobileNavTile(context, 'Contact', 4),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // FUNGSI MEMBUKA WEBSITE SOSIAL MEDIA
  Widget _socialButton({
    required String imagePath,
    required String tooltip,
    required String url,
  }) {
    return InkWell(
      onTap: () async {
        final Uri uri = Uri.parse(url);

        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      },
      borderRadius: BorderRadius.circular(30),
      child: Tooltip(
        message: tooltip,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: SvgPicture.asset(
            imagePath,
            width: 32,
            height: 32,
            colorFilter: const ColorFilter.mode(
              Colors.black87,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }

  // MENU MOBILE
  Widget _mobileNavTile(
      BuildContext context,
      String title,
      int index,
      ) {
    return ListTile(
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        onPageChanged(index);
      },
    );
  }
}
