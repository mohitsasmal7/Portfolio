import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

// --- Data Model ---
class CareerEvent {
  final String year;
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final bool isCurrent;

  CareerEvent({
    required this.year,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    this.isCurrent = false,
  });
}

class CareerTimeline extends StatefulWidget {
  const CareerTimeline({super.key});

  @override
  State<CareerTimeline> createState() => _CareerTimelineState();
}

class _CareerTimelineState extends State<CareerTimeline> {
  final ScrollController _scrollController = ScrollController();
  final Map<int, GlobalKey> _itemKeys = {};
  final Set<int> _activeIndices = {};

  final List<CareerEvent> careerEvents = [
    CareerEvent(
      year: "2025 – Present",
      title: "India AI Impact Summit & Global Technology Summit",
      subtitle: "Delegator",
      description:
          "Representing India in multiple international summits. Served as a key bilateral delegate facilitating high-level discourse between Indian and Dutch stakeholders.",
      icon: Icons.public,
      isCurrent: true,
    ),
    CareerEvent(
      year: "2024 – Present",
      title: "Lead Full Stack Flutter Developer",
      subtitle: "Freelance",
      description:
          "Freelancer since August 2024",
      icon: Icons.work_rounded,
      isCurrent: true,
    ),
    CareerEvent(
      year: "May 23-24, 2025",
      title: "Strategic Representative",
      subtitle: "Rising Northeast Summit 2025 | Ministry of DoNER",
      description:
          "Represented India's central policy interests at the inaugural Rising Northeast Investors Summit. Played a pivotal role in the B2G track.",
      icon: Icons.layers_rounded,
    ),
    CareerEvent(
      year: "April 10-11, 2025",
      title: "Special Invitee: Global Tech Summit 2025",
      subtitle: "Carnegie India & Ministry of External Affairs",
      description:
          "Special Invitee to India's flagship geotechnology summit. Participated in high-level deliberations under the theme 'Sambhavna'.",
      icon: Icons.emoji_events_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < careerEvents.length; i++) {
      _itemKeys[i] = GlobalKey();
    }
    _scrollController.addListener(_checkScrollProgress);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkScrollProgress());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _checkScrollProgress() {
    final double triggerLine = MediaQuery.of(context).size.height * 0.8;
    
    final Set<int> newActiveIndices = {};

    for (int i = 0; i < careerEvents.length; i++) {
      final key = _itemKeys[i];
      if (key?.currentContext != null) {
        final RenderBox box = key!.currentContext!.findRenderObject() as RenderBox;
        final Offset position = box.localToGlobal(Offset.zero);
        
        // If the top of the item is above the trigger line, it's "Active"
        if (position.dy < triggerLine) {
          newActiveIndices.add(i);
        }
      } else {

        if (_activeIndices.contains(i + 1) || _scrollController.offset > 500) {
           newActiveIndices.add(i);
        }
      }
    }


    if (newActiveIndices.length != _activeIndices.length || 
        !newActiveIndices.containsAll(_activeIndices)) {
      setState(() {
        _activeIndices.clear();
        _activeIndices.addAll(newActiveIndices);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 51, 18, 110),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
              child: Column(
                children: [
                  Text(
                    "Career Journey",
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ).animate().fadeIn().slideY(begin: -0.2, end: 0),
                  const SizedBox(height: 8),
                  Text(
                    "An evolving path of leadership, innovation, and impact",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(fontSize: 16, color: Colors.white60),
                  ).animate().fadeIn(delay: 200.ms),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // Timeline List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final isGlowing = _activeIndices.contains(index);
                final isNextGlowing = _activeIndices.contains(index + 1);

                return TimelineItem(
                  key: _itemKeys[index], // Attach the GlobalKey
                  event: careerEvents[index],
                  isLeftAligned: index % 2 == 0,
                  isFirst: index == 0,
                  isLast: index == careerEvents.length - 1,
                  index: index,
                  isGlowing: isGlowing,
                  isNextGlowing: isNextGlowing,
                );
              },
              childCount: careerEvents.length,
            ),
          ),
          
          const SliverPadding(padding: EdgeInsets.only(bottom: 150)),
        ],
      ),
    );
  }
}
class TimelineItem extends StatelessWidget {
  final CareerEvent event;
  final bool isLeftAligned;
  final bool isFirst;
  final bool isLast;
  final int index;
  final bool isGlowing;
  final bool isNextGlowing; 

  const TimelineItem({
    super.key,
    required this.event,
    required this.isLeftAligned,
    required this.isFirst,
    required this.isLast,
    required this.index,
    required this.isGlowing,
    required this.isNextGlowing,
  });

  @override
  Widget build(BuildContext context) {
    final delay = (100 * index).ms;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. LEFT CONTENT
          Expanded(
            child: isLeftAligned
                ? _buildCard(context)
                : _buildDateLabel(context, true),
          ),


          SizedBox(
            width: 50,
            child: Column(
              children: [

                Expanded(
                  child: isFirst
                      ? const SizedBox()
                      : _buildProgressLine(

                          isActive: isGlowing, 
                        ),
                ),


                _buildProgressIcon(delay),


                Expanded(
                  child: isLast
                      ? _buildTailGradientLine(isGlowing)
                      : _buildProgressLine(

                          isActive: isNextGlowing, 
                        ),
                ),
              ],
            ),
          ),


          Expanded(
            child: isLeftAligned
                ? _buildDateLabel(context, false)
                : _buildCard(context),
          ),
        ],
      ),
    );
  }


  Widget _buildProgressLine({required bool isActive}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      width: 3,
      margin: const EdgeInsets.symmetric(vertical: 0), 
      decoration: BoxDecoration(

        color: isActive 
            ? Colors.white.withOpacity(0.8) 
            : Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(2),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: Colors.white.withOpacity(0.6),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: Colors.deepPurpleAccent.withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ]
            : [],
      ),
    );
  }


  Widget _buildTailGradientLine(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      width: 3,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            isActive ? Colors.white.withOpacity(0.8) : Colors.white.withOpacity(0.1),
            Colors.transparent,
          ],
        ),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: Colors.white.withOpacity(0.4),
                  blurRadius: 10,
                )
              ]
            : [],
      ),
    );
  }


  Widget _buildProgressIcon(Duration delay) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5FA),
        shape: BoxShape.circle,
        border: Border.all(
          // Border glows if active
          color: isGlowing 
              ? (event.isCurrent ? Colors.white : Colors.white)
              : Colors.white.withOpacity(0.1),
          width: 3,
        ),
        boxShadow: isGlowing
            ? [
                BoxShadow(
                  color: event.isCurrent
                      ? Colors.white.withOpacity(0.8)
                      : Colors.white.withOpacity(0.5),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ]
            : [],
      ),
      child: Icon(
        event.icon,
        size: 20,
        color: isGlowing 
            ? const Color(0xFF33126E) // Active Icon Color
            : Colors.grey.withOpacity(0.3), // Inactive Icon Color
      ),
    ).animate(delay: delay).scale(curve: Curves.easeOutBack).fadeIn();
  }

  Widget _buildCard(BuildContext context) {
    final delay = (200 * index).ms;
    return Container(
      margin: EdgeInsets.only(
        left: isLeftAligned ? 10 : 20,
        right: isLeftAligned ? 20 : 10,
        top: 10,
        bottom: 30,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment:
              isLeftAligned ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              event.title,
              textAlign: isLeftAligned ? TextAlign.right : TextAlign.left,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              event.subtitle,
              textAlign: isLeftAligned ? TextAlign.right : TextAlign.left,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF33126E),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              event.description,
              textAlign: isLeftAligned ? TextAlign.right : TextAlign.left,
              style: GoogleFonts.poppins(
                fontSize: 13,
                height: 1.5,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: delay).fadeIn().slideY(begin: 0.3, end: 0);
  }

  Widget _buildDateLabel(BuildContext context, bool isLeft) {
    final delay = (200 * index).ms;
    return Container(
      alignment: isLeft ? Alignment.centerRight : Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        event.year,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          // Date also dims/glows
          color: isGlowing ? Colors.white : Colors.white.withOpacity(0.2),
        ),
      ),
    ).animate(delay: delay + 200.ms).fadeIn().slideX();
  }
}