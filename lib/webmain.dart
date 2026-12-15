
import 'package:flutter/material.dart';
import 'component.dart';
import 'Web/contact.dart';

class WebMain extends StatelessWidget {
  final int activeIndex;
  final VoidCallback onBackFromBlog;

  const WebMain({
    super.key,
    required this.activeIndex,
    required this.onBackFromBlog,
  });

  @override
  Widget build(BuildContext context) {
    switch (activeIndex) {
      case 0:
        return const _WebHomePage();
      case 1:
        return const _WebWorksPage();
      case 2:
        return _WebBlogPage(onBack: onBackFromBlog);
      case 3:
        return const _WebAboutPage();
      case 4:
        return const ContactWeb();
      default:
        return const _WebHomePage();
    }
  }
}

// =========================================================================
// HALAMAN 0: HOME
// =========================================================================

class _WebHomePage extends StatelessWidget {
  const _WebHomePage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // 1. HERO
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 140,
              vertical: 100,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 10,
                        ),
                        decoration: const BoxDecoration(
                          color: Color(0xFF64FFDA),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(25),
                            topRight: Radius.circular(25),
                            bottomRight: Radius.circular(25),
                          ),
                        ),
                        child: const Text(
                          "Hello I'm",
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Helen Can',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Flutter developer',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.black87,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 28),
                      const InfoRow(
                        icon: Icons.email,
                        text: 'helencan@itbss.ac.id',
                      ),
                      const SizedBox(height: 12),
                      const InfoRow(
                        icon: Icons.phone,
                        text: '+62 838 2172 1634',
                      ),
                      const SizedBox(height: 12),
                      const InfoRow(
                        icon: Icons.location_on,
                        text: 'Pontianak, Indonesia',
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 310,
                  height: 310,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.black87,
                      width: 2.5,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xFF64FFDA),
                        spreadRadius: 3,
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'images/foto_profil.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(
                            color: const Color(0xFFF3D2C1),
                            child: const Icon(
                              Icons.person,
                              size: 140,
                              color: Colors.black54,
                            ),
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 2. ABOUT ME
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 140,
              vertical: 100,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Image.asset(
                    'images/web.png',
                    height: 320,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(
                      Icons.devices,
                      size: 200,
                      color: Colors.teal,
                    ),
                  ),
                ),
                const SizedBox(width: 80),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'About me',
                        style: TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        "Hello! I'm Helen Can. I specialize in Flutter development. "
                            "I strive to ensure astounding performance with state of "
                            "the art security for Android, iOS, Web, Mac, Linux and Windows.",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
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
              ],
            ),
          ),

          // 3. WHAT I DO?
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 120,
              vertical: 100,
            ),
            child: Column(
              children: [
                const Text(
                  'What I do?',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    AnimatedServiceCard(
                      title: 'Web development',
                      description:
                      'Do you need a responsive, fast, and modern website? Flutter Web delivers consistent UI across browsers.',
                      icon: Icons.web,
                      accentColor: Colors.blueAccent,
                      imagePath: 'images/webl.png',
                    ),
                    AnimatedServiceCard(
                      title: 'App development',
                      description:
                      "Do you need a high-performance, responsive and beautiful app? Don't worry. I've got you covered.",
                      icon: Icons.phone_android,
                      accentColor: Colors.deepPurpleAccent,
                      imagePath: 'images/app.png',
                    ),
                    AnimatedServiceCard(
                      title: 'Back-end development',
                      description:
                      "Do you want your back-end to be highly scalable and secure? Let's have a conversation on how I can help you with that.",
                      icon: Icons.local_fire_department,
                      accentColor: Colors.amber,
                      isFirebaseStyle: true,
                      imagePath: 'images/firebase.png',
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 4. CONTACT ME
          const ContactSection(
            isMobile: false,
            showImage: false,
          ),
        ],
      ),
    );
  }
}

// =========================================================================
// HALAMAN 1: WORKS
// =========================================================================

class _WebWorksPage extends StatelessWidget {
  const _WebWorksPage();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 380,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.grey.shade200,
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'images/works.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(
                        color: Colors.blueGrey.shade100,
                        child: const Icon(
                          Icons.computer,
                          size: 120,
                          color: Colors.blueGrey,
                        ),
                      ),
                ),
                Container(
                  color: Colors.black.withOpacity(0.15),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 140,
              vertical: 70,
            ),
            child: Column(
              children: [
                const Text(
                  'Works',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 60),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    FloatingPortfolioImage(
                      child: Container(
                        width: 340,
                        height: 220,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: const Color(0xFF64FFDA),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF64FFDA)
                                  .withOpacity(0.45),
                              blurRadius: 24,
                              spreadRadius: 2,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            'images/work_portofolio.png',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.image,
                              size: 80,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 90),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: const [
                          Text(
                            'Portfolio',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 18),
                          Text(
                            'Deployed on Android, iOS and Web, the portfolio project was truly an achievement. '
                                'I used Flutter to develop the beautiful and responsive UI and Firebase for the back-end.',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// =========================================================================
// HALAMAN 2: BLOG
// =========================================================================

class _WebBlogPage extends StatefulWidget {
  final VoidCallback onBack;

  const _WebBlogPage({
    required this.onBack,
  });

  @override
  State<_WebBlogPage> createState() => _WebBlogPageState();
}

class _WebBlogPageState extends State<_WebBlogPage> {
  bool _isExpanded = false;

  static const String _article =
      'Flutter has rapidly become one of the most sought-after frameworks for cross-platform mobile development. As developers worldwide are making the shift to Flutter, the demand for comprehensive learning resources is on the rise. Enter the "Flutter Course by Coding Liquids" - a course that promises to take you from Flutter novice to pro. Let\'s dive into what makes this course stand out. '
      '1. Comprehensive Curriculum: Coding Liquids has meticulously designed the curriculum to cater to both beginners and those with some prior Flutter experience. The course starts with the basics – Dart programming, Flutter\'s architecture, and widget theory. As you progress, you\'ll delve into more advanced topics like state management, API integration, and package utilization. '
      '2. Hands-on Learning: What\'s learning without practical application? The course ensures that you\'re not just passively consuming content. With numerous projects, assignments, and quizzes, you get to apply what you\'ve learned, ensuring that the knowledge sticks. '
      '3. Expert Mentorship: Behind this course is the expertise of Sagnik Bhattacharya, the founder of Coding Liquids. With his vast experience in Flutter development, Sagnik brings invaluable insights, tips, and best practices to the table. His teaching methodology is clear, concise, and engaging, making complex topics easily digestible. '
      '4. Active Community Support: Enrolling in the Flutter Course by Coding Liquids gives you access to a vibrant community of fellow learners and experts. Whether you\'re stuck with a bug or need feedback on your project, the community is always there to assist. '
      '5. Future-Proof Your Skills: Flutter is not just about mobile development. With its expanding horizons into web and desktop, the course ensures you\'re equipped to handle Flutter\'s broader ecosystem. By the end of this course, you\'ll be confident in building applications that run seamlessly across different platforms. '
      'Conclusion: The "Flutter Course by Coding Liquids" is more than just a series of video lectures. It\'s a holistic learning experience that ensures you\'re industry-ready by the end of it. Whether you\'re looking to switch careers, upskill, or fuel a personal project, this course is your gateway into the world of Flutter. So, are you ready to embark on your Flutter journey with Coding Liquids?';

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 380,
          pinned: true,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.black87,
            ),
            onPressed: widget.onBack,
          ),
          actions: [
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(
                  Icons.menu,
                  color: Colors.black87,
                ),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
            const SizedBox(width: 12),
          ],
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsetsDirectional.only(
              start: 35,
              bottom: 16,
            ),
            title: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),
              color: Colors.black,
              child: const Text(
                'Welcome to my blog',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'images/blog.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(
                        color: Colors.teal.shade200,
                      ),
                ),
              ],
            ),
          ),
        ),

        // KOTAK ARTIKEL
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 35,
              vertical: 30,
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.black87,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // JUDUL DAN IKON PANAH
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            color: Colors.black,
                            child: const Text(
                              'Dive Deep into Flutter with Coding Liquids: A Comprehensive Course',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_drop_down_circle_outlined,
                          color: Colors.black87,
                          size: 30,
                        ),
                        onPressed: () {
                          setState(() {
                            _isExpanded = !_isExpanded;
                          });
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // ISI ARTIKEL
                  Text(
                    _article,
                    maxLines: _isExpanded ? null : 3,
                    overflow: _isExpanded
                        ? TextOverflow.visible
                        : TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // AREA PUTIH AGAR BISA DI-SCROLL
        SliverToBoxAdapter(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
          ),
        ),
      ],
    );
  }
}

// =========================================================================
// HALAMAN 3: ABOUT
// =========================================================================

class _WebAboutPage extends StatelessWidget {
  const _WebAboutPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: 140,
        vertical: 80,
      ),
      child: Column(
        children: [
          // BAGIAN ATAS: ABOUT ME + FOTO PROFIL
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'About me',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      "Hello! I'm Helen Can. I specialize in flutter development. "
                          "I strive to ensure astounding performance with state of "
                          "the art security for Android, Ios, Web, Mac, Linux and Windows.",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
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
              const SizedBox(width: 60),
              Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.black87,
                    width: 2.5,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0xFF64FFDA),
                      spreadRadius: 3,
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'images/foto_profil.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(
                      Icons.person,
                      size: 120,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 110),

          // ZIG-ZAG 1: WEB DEVELOPMENT
          Row(
            children: [
              const AnimatedServiceCard(
                title: '',
                description:
                'Membangun website modern dan responsif menggunakan Flutter Web.',
                icon: Icons.web,
                accentColor: Colors.blueAccent,
                imagePath: 'images/webl.png',
              ),
              const SizedBox(width: 90),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Text(
                      'Web development',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      "I'm here to build your presence online with state of the art web apps",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 90),

          // ZIG-ZAG 2: APP DEVELOPMENT
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Text(
                      'App development',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      "Do you need a high-performance, responsive and beautiful app? Don't worry. I've got you covered.",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 90),
              const AnimatedServiceCard(
                title: '',
                description:
                'Mengembangkan aplikasi mobile Android dan iOS lintas platform.',
                icon: Icons.phone_android,
                accentColor: Colors.deepPurpleAccent,
                imagePath: 'images/app.png',
              ),
            ],
          ),

          const SizedBox(height: 90),

          // ZIG-ZAG 3: BACK-END DEVELOPMENT
          Row(
            children: [
              const AnimatedServiceCard(
                title: '',
                description:
                'Integrasi Firebase untuk database real-time dan keamanan cloud.',
                icon: Icons.local_fire_department,
                accentColor: Colors.amber,
                isFirebaseStyle: true,
                imagePath: 'images/firebase.png',
              ),
              const SizedBox(width: 90),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Text(
                      'Back-end development',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      "Do you want your back-end to be highly scalable and secure? Let's have a conversation on how I can help you with that.",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

// =========================================================================
// ANIMASI FOTO PORTOFOLIO WORKS
// =========================================================================

class FloatingPortfolioImage extends StatefulWidget {
  final Widget child;

  const FloatingPortfolioImage({
    super.key,
    required this.child,
  });

  @override
  State<FloatingPortfolioImage> createState() =>
      _FloatingPortfolioImageState();
}

class _FloatingPortfolioImageState extends State<FloatingPortfolioImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: -5,
      end: 5,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
