
import 'package:flutter/material.dart';

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool center;

  const InfoRow({
    super.key,
    required this.icon,
    required this.text,
    this.center = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
      center ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: Colors.black87),
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(fontSize: 15, color: Colors.black87),
        ),
      ],
    );
  }
}

class SkillChip extends StatelessWidget {
  final String label;

  const SkillChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF64FFDA), width: 1.5),
        borderRadius: BorderRadius.circular(6),
        color: Colors.white,
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController? controller;
  final int maxLines;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: Colors.black45,
              fontSize: 14,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Colors.teal,
                width: 1.2,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Color(0xFF64FFDA),
                width: 2.2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ================================================================
// WIDGET KARTU BERANIMASI UNTUK BAGIAN WHAT I DO DAN ABOUT
// ================================================================

class AnimatedServiceCard extends StatefulWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
  final bool isFirebaseStyle;
  final String? imagePath;

  const AnimatedServiceCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
    this.isFirebaseStyle = false,
    this.imagePath,
  });

  @override
  State<AnimatedServiceCard> createState() =>
      _AnimatedServiceCardState();
}

class _AnimatedServiceCardState extends State<AnimatedServiceCard>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  bool _isFlipped = false;

  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(
      begin: -5.0,
      end: 5.0,
    ).animate(
      CurvedAnimation(
        parent: _floatController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => setState(() => _isFlipped = !_isFlipped),
        child: AnimatedBuilder(
          animation: _floatAnimation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(
                0,
                _isHovered ? -12 : _floatAnimation.value,
              ),
              child: child,
            );
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            width: 280,
            height: 290,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFFE6E3EC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFF64FFDA),
                width: _isHovered ? 2.5 : 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF64FFDA).withOpacity(
                    _isHovered ? 0.55 : 0.30,
                  ),
                  blurRadius: _isHovered ? 28 : 18,
                  spreadRadius: _isHovered ? 3 : 1,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: _isFlipped
                  ? Column(
                key: const ValueKey('back'),
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    widget.description,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '(Klik untuk kembali)',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ],
              )
                  : Column(
                key: const ValueKey('front'),
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Center(
                      child: widget.imagePath != null
                          ? Image.asset(
                        widget.imagePath!,
                        width: 180,
                        height: 150,
                        fit: BoxFit.contain,
                      )
                          : widget.isFirebaseStyle
                          ? Row(
                        mainAxisAlignment:
                        MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.local_fire_department,
                            size: 56,
                            color: Colors.amber,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Firebase',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      )
                          : AnimatedScale(
                        scale: _isHovered ? 1.12 : 1.0,
                        duration: const Duration(
                          milliseconds: 250,
                        ),
                        child: Icon(
                          widget.icon,
                          size: 110,
                          color: widget.accentColor,
                        ),
                      ),
                    ),
                  ),
                  if (widget.title.isNotEmpty)
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ================================================================
// SECTION CONTACT ME
// FOTO HANYA MUNCUL JIKA showImage = true
// ================================================================

class ContactSection extends StatefulWidget {
  final bool isMobile;
  final bool showImage;

  const ContactSection({
    super.key,
    this.isMobile = false,
    this.showImage = true,
  });

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pesan berhasil dikirim!'),
        backgroundColor: Colors.teal,
      ),
    );

    _firstNameController.clear();
    _lastNameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _messageController.clear();
  }

  // FOTO CONTACT
  Widget _buildContactImage() {
    return SizedBox(
      width: double.infinity,
      height: widget.isMobile ? 220 : 380,
      child: Image.asset(
        'images/contact_image.jpg',
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: const Color(0xFFE6E3EC),
            alignment: Alignment.center,
            child: const Text(
              'Gambar contact_image.jpg tidak ditemukan',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
          );
        },
      ),
    );
  }

  // FORM CONTACT
  Widget _buildContactForm() {
    return Column(
      children: [
        if (widget.isMobile) ...[
          CustomTextField(
            label: 'First Name',
            hint: 'Please type first name',
            controller: _firstNameController,
          ),
          const SizedBox(height: 16),

          CustomTextField(
            label: 'Last Name',
            hint: 'Please type last name',
            controller: _lastNameController,
          ),
          const SizedBox(height: 16),

          CustomTextField(
            label: 'Email',
            hint: 'Please type email address',
            controller: _emailController,
          ),
          const SizedBox(height: 16),

          CustomTextField(
            label: 'Phone number',
            hint: 'Please type phone number',
            controller: _phoneController,
          ),
          const SizedBox(height: 16),

          CustomTextField(
            label: 'Message',
            hint: 'Please type your message',
            controller: _messageController,
            maxLines: 5,
          ),
        ] else ...[
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  label: 'First Name',
                  hint: 'Please type first name',
                  controller: _firstNameController,
                ),
              ),
              const SizedBox(width: 80),
              Expanded(
                child: CustomTextField(
                  label: 'Last Name',
                  hint: 'Please type last name',
                  controller: _lastNameController,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  label: 'Email',
                  hint: 'Please type email address',
                  controller: _emailController,
                ),
              ),
              const SizedBox(width: 80),
              Expanded(
                child: CustomTextField(
                  label: 'Phone number',
                  hint: 'Please type phone number',
                  controller: _phoneController,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          CustomTextField(
            label: 'Message',
            hint: 'Please type your message',
            controller: _messageController,
            maxLines: 6,
          ),
        ],

        SizedBox(height: widget.isMobile ? 28 : 35),

        SizedBox(
          width: widget.isMobile ? 200 : 220,
          height: widget.isMobile ? 50 : 55,
          child: ElevatedButton(
            onPressed: _handleSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF64FFDA),
              foregroundColor: Colors.black87,
              elevation: 6,
              shadowColor: const Color(0xFF64FFDA).withOpacity(0.6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'Submit',
              style: TextStyle(
                fontSize: widget.isMobile ? 17 : 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // GAMBAR HANYA DITAMPILKAN JIKA DIIZINKAN
        if (widget.showImage) _buildContactImage(),

        // CONTACT ME DAN FORMULIR
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: widget.isMobile ? 24 : 200,
            vertical: widget.isMobile ? 50 : 80,
          ),
          child: Column(
            children: [
              Text(
                'Contact me',
                style: TextStyle(
                  fontSize: widget.isMobile ? 30 : 38,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              SizedBox(height: widget.isMobile ? 30 : 45),

              _buildContactForm(),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ],
    );
  }
}
