
import 'package:flutter/material.dart';
import 'component.dart';

class MobileMain extends StatelessWidget {
  final int activeIndex;
  final VoidCallback onBackFromBlog;

  const MobileMain({
    super.key,
    required this.activeIndex,
    required this.onBackFromBlog,
  });

  @override
  Widget build(BuildContext context) {
    switch (activeIndex) {
      case 0:
        return const _MobileHomePage();
      case 1:
        return const _MobileWorksPage();
      case 2:
        return _MobileBlogPage(onBack: onBackFromBlog);
      case 3:
        return const _MobileAboutPage();
      case 4:
        return const SingleChildScrollView(
          child: ContactSection(isMobile: true),
        );
      default:
        return const _MobileHomePage();
    }
  }
}

// ======================================================
// HOME PAGE
// ======================================================

class _MobileHomePage extends StatelessWidget {
  const _MobileHomePage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // HERO SECTION
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 50,
            ),
            child: Column(
              children: [
                Container(
                  width: 210,
                  height: 210,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.black87,
                      width: 2,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xFF64FFDA),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'images/foto_profil.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.person,
                          size: 100,
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: const BoxDecoration(
                    color: Color(0xFF64FFDA),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: const Text(
                    "Hello I'm",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  'Helen Can',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Flutter developer',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 22),

                // EMAIL
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.email,
                      size: 18,
                      color: Colors.black87,
                    ),
                    const SizedBox(width: 12),
                    const Flexible(
                      child: Text(
                        'helencan@itbss.ac.id',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // PHONE NUMBER
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.phone,
                      size: 18,
                      color: Colors.black87,
                    ),
                    const SizedBox(width: 12),
                    const Flexible(
                      child: Text(
                        '+62 838 2172 1634',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // LOCATION
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 18,
                      color: Colors.black87,
                    ),
                    const SizedBox(width: 12),
                    const Flexible(
                      child: Text(
                        'Pontianak, Indonesia',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ABOUT ME SECTION
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 50,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    'images/web.png',
                    height: 210,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.devices,
                        size: 120,
                        color: Colors.teal,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  'About me',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 14),

                const Text(
                  "Hello! I'm Helen Can I specialize in flutter development. "
                      "I strive to ensure astounding performance with state of "
                      "the art security for Android, Ios, Web, Mac, Linux and Windows",
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    SkillChip(label: 'Flutter'),
                    SkillChip(label: 'Firebase'),
                    SkillChip(label: 'Android'),
                    SkillChip(label: 'IOS'),
                    SkillChip(label: 'Windows'),
                  ],
                ),
              ],
            ),
          ),

          // WHAT I DO SECTION
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 50,
            ),
            child: Column(
              children: const [
                Text(
                  'What I do?',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 35),

                AnimatedServiceCard(
                  title: 'Web development',
                  description:
                  'Membangun website responsif dan modern menggunakan Flutter Web.',
                  icon: Icons.web,
                  accentColor: Colors.blueAccent,
                  imagePath: 'images/webl.png',
                ),

                SizedBox(height: 30),

                AnimatedServiceCard(
                  title: 'App development',
                  description:
                  'Mengembangkan aplikasi mobile Android & iOS lintas platform.',
                  icon: Icons.phone_android,
                  accentColor: Colors.deepPurpleAccent,
                  imagePath: 'images/app.png',
                ),

                SizedBox(height: 30),

                AnimatedServiceCard(
                  title: 'Back-end development',
                  description:
                  'Integrasi database real-time dan autentikasi dengan Firebase.',
                  icon: Icons.local_fire_department,
                  accentColor: Colors.amber,
                  isFirebaseStyle: true,
                  imagePath: 'images/firebase.png',
                ),
              ],
            ),
          ),

          // CONTACT SECTION
          const ContactSection(isMobile: true),
        ],
      ),
    );
  }
}

// ======================================================
// WORKS PAGE
// ======================================================

class _MobileWorksPage extends StatelessWidget {
  const _MobileWorksPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Text(
            'Works',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFF64FFDA),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF64FFDA).withOpacity(0.4),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Column(
              children: [
                Image.asset(
                  'images/work_portofolio.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.web,
                      size: 70,
                      color: Colors.teal,
                    );
                  },
                ),

                const SizedBox(height: 16),

                const Text(
                  'Portfolio',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Deployed on Android, iOS and Web, the portfolio project was truly an achievement. '
                      'I used Flutter to develop the beautiful and responsive UI and Firebase for the back-end.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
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

// ======================================================
// BLOG PAGE
// ======================================================

class _MobileBlogPage extends StatelessWidget {
  final VoidCallback onBack;

  const _MobileBlogPage({
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: onBack,
          ),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            color: Colors.black,
            child: const Text(
              'Welcome to my blog',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black87,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Dive Deep into Flutter with Helen Can',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  'Flutter has rapidly become one of the most sought-after frameworks for cross-platform mobile and web development.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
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

// ======================================================
// ABOUT PAGE
// ======================================================

class _MobileAboutPage extends StatelessWidget {
  const _MobileAboutPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Text(
            'About me',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Hello! I'm Helen Can I specialize in flutter development. "
                "I strive to ensure astounding performance with state of "
                "the art security for Android, Ios, Web, Mac, Linux and Windows",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 35),

          const AnimatedServiceCard(
            title: 'Web development',
            description:
            "I'm here to build your presence online with state of the art web apps",
            icon: Icons.web,
            accentColor: Colors.blueAccent,
            imagePath: 'images/webl.png',
          ),

          const SizedBox(height: 25),

          const AnimatedServiceCard(
            title: 'App development',
            description:
            "Do you need a high-performance, responsive and beautiful app? Don't worry. I've got you covered.",
            icon: Icons.phone_android,
            accentColor: Colors.deepPurpleAccent,
            imagePath: 'images/app.png',
          ),

          const SizedBox(height: 25),

          const AnimatedServiceCard(
            title: 'Back-end development',
            description:
            "Do you want your back-end to be highly scalable and secure? Let's have a conversation.",
            icon: Icons.local_fire_department,
            accentColor: Colors.amber,
            isFirebaseStyle: true,
            imagePath: 'images/firebase.png',
          ),
        ],
      ),
    );
  }
}
