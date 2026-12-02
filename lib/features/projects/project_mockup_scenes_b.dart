import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'project_mockup_visual.dart';

class VideoTutoringScene extends StatelessWidget {
  const VideoTutoringScene({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: MockupFrame(
            highlighted: true,
            child: Stack(
              children: [
                const Center(
                  child: Icon(
                    Icons.videocam_rounded,
                    size: 28,
                    color: AppColors.primaryAccentHover,
                  ),
                ),
                Positioned(
                  right: 4,
                  bottom: 4,
                  child: Container(
                    width: 40,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.borderHover),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Wrap(
          spacing: 6,
          runSpacing: 4,
          alignment: WrapAlignment.center,
          children: [
            MockupPillTag('Live Session', blue: true),
            MockupPillTag('Audio'),
            MockupPillTag('Chat'),
          ],
        ),
      ],
    );
  }
}

class OfflineGoalsScene extends StatelessWidget {
  const OfflineGoalsScene({super.key});

  @override
  Widget build(BuildContext context) {
    return const MockupFrame(
      highlighted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MockupPillTag('Offline Sync', blue: true),
              Icon(
                Icons.cloud_done_outlined,
                size: 14,
                color: AppColors.primaryAccentHover,
              ),
            ],
          ),
          _GoalRow(done: true),
          _GoalRow(done: true),
          _GoalRow(done: false),
        ],
      ),
    );
  }
}

class _GoalRow extends StatelessWidget {
  const _GoalRow({required this.done});

  final bool done;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          done
              ? Icons.check_circle_rounded
              : Icons.radio_button_unchecked_rounded,
          size: 14,
          color: done ? AppColors.primaryAccentHover : AppColors.mutedText,
        ),
        const SizedBox(width: 8),
        Expanded(child: MockupBar(blue: done)),
      ],
    );
  }
}

class CoursePlayerScene extends StatelessWidget {
  const CoursePlayerScene({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          flex: 3,
          child: MockupFrame(
            highlighted: true,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Center(
                    child: Icon(
                      Icons.play_circle_outline_rounded,
                      size: 30,
                      color: AppColors.primaryAccentHover,
                    ),
                  ),
                ),
                MockupBar(height: 5, blue: true),
              ],
            ),
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: MockupFrame(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                MockupPillTag('Video', blue: true),
                MockupPillTag('PDF Notes'),
                MockupPillTag('Modules'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class RepairBookingScene extends StatelessWidget {
  const RepairBookingScene({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: MockupFrame(
            highlighted: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MockupPillTag('Customer', blue: true),
                MockupBar(width: 60),
                MockupBar(height: 16, blue: true),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: Icon(
            Icons.build_circle_outlined,
            size: 16,
            color: AppColors.primaryAccentHover,
          ),
        ),
        Expanded(
          child: MockupFrame(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MockupPillTag('Vendor'),
                MockupBar(width: 56),
                MockupBar(height: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
