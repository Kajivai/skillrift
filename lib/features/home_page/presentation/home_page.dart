import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:provider/provider.dart';
import 'package:skillrift/cores/utils/colors.dart';
import 'package:skillrift/features/home_page/provider/home_provider.dart';
import 'package:skillrift/shared_widgets/custom_text.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PersistentTabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HomeProvider>(context, listen: false).getInfo();
    });
  }

  List<Widget> _buildScreens() {
    return const [HomeTab(), JobsTab(), ChatTab(), ProfileTab()];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.home_rounded),
        title: "Home",
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.work_rounded),
        title: "Jobs",
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.chat_bubble_rounded),
        title: "Chat",
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.person_rounded),
        title: "Profile",
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),

      backgroundColor: Colors.white,

      decoration: NavBarDecoration(
        borderRadius: BorderRadius.circular(24),
        colorBehindNavBar: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),

      animationSettings: const NavBarAnimationSettings(
        navBarItemAnimation: ItemAnimationSettings(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        ),
        screenTransitionAnimation: ScreenTransitionAnimationSettings(
          animateTabTransition: true,
          duration: Duration(milliseconds: 300),
          screenTransitionAnimationType: ScreenTransitionAnimationType.slide,
        ),
      ),

      navBarStyle: NavBarStyle.style3,

      confineToSafeArea: true,
      resizeToAvoidBottomInset: true,
      hideNavigationBarWhenKeyboardAppears: true,
    );
  }
}

/// ================= HOME TAB =================

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, homePro, child) {
        final user = homePro.freelancerInfo.user;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 3,
            shadowColor: primaryColor,
            toolbarHeight: 80,

            title: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: user?.profilePic != null
                      ? NetworkImage(user!.profilePic!)
                      : null,
                  child: user?.profilePic == null
                      ? const Icon(Icons.person, size: 30)
                      : null,
                ),

                const SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      dataStr: "Hello,",
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),

                    RichText(
                      text: TextSpan(
                        text: "Namaste, ",
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        children: [
                          TextSpan(
                            text: user?.fullName ?? "",
                            style: TextStyle(color: primaryColor),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.notifications_outlined,
                  color: primaryColor,
                  size: 28,
                ),
              ),
            ],
          ),

          body: const Center(
            child: Text(
              "Home Screen",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }
}

/// ================= JOBS TAB =================

class JobsTab extends StatelessWidget {
  const JobsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Jobs"), backgroundColor: primaryColor),
      body: const Center(
        child: Text("Jobs Screen", style: TextStyle(fontSize: 22)),
      ),
    );
  }
}

/// ================= CHAT TAB =================

class ChatTab extends StatelessWidget {
  const ChatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chat"), backgroundColor: primaryColor),
      body: const Center(
        child: Text("Chat Screen", style: TextStyle(fontSize: 22)),
      ),
    );
  }
}

/// ================= PROFILE TAB =================

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: primaryColor,
      ),
      body: const Center(
        child: Text("Profile Screen", style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
