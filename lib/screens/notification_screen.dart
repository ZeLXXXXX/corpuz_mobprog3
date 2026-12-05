import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/widgets/notification_card.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        'John Allen liked your post',
        'Reacted to your latest feed update.',
        '2m ago',
        Icons.thumb_up,
        true,
      ),
      (
        'Lheea commented on a photo',
        '"Definition of peace"',
        '8m ago',
        Icons.comment,
        true,
      ),
      (
        'Miguel posted a new update',
        '"Tara hiking!"',
        '15m ago',
        Icons.hiking,
        true,
      ),
      (
        'Jerrymie shared a post',
        '"Drizzy Drake"',
        '25m ago',
        Icons.repeat,
        false,
      ),
      (
        'Sophia updated her status',
        '"🤒🤮🤮"',
        '40m ago',
        Icons.sentiment_very_dissatisfied,
        true,
      ),
      (
        'Karl posted a photo',
        '"Photoshoot Class"',
        '1h ago',
        Icons.camera_alt,
        false,
      ),
      (
        'Ashton shared a post',
        '"shared post from John Allen"',
        '1h ago',
        Icons.share,
        false,
      ),
      (
        'Jade ashley posted an update',
        '"Miss kona sya 😃"',
        '2h ago',
        Icons.favorite,
        false,
      ),
      (
        'Jerome posted a text update',
        '"alipin ni jazmine"',
        '3h ago',
        Icons.chat_bubble_outline,
        false,
      ),
      (
        'King rex posted an update',
        '"tara shot 🍺🍻"',
        '4h ago',
        Icons.local_bar,
        false,
      ),
      (
        'John allen followed you',
        'Started following your Instagram profile.',
        '5h ago',
        Icons.person_add,
        false,
      ),
      (
        'Lheea liked your comment',
        'Liked your reply on the feed.',
        '6h ago',
        Icons.thumb_up_alt_outlined,
        false,
      ),
      (
        'Miguel mentioned you',
        'Tagged you in a hiking post.',
        '8h ago',
        Icons.alternate_email,
        false,
      ),
      (
        'Jerrymie reacted to a post',
        'Sent a reaction to a recent post.',
        '10h ago',
        Icons.emoji_emotions,
        false,
      ),
      (
        'Sophia viewed your profile',
        'Checked out your recent activity.',
        '12h ago',
        Icons.visibility,
        false,
      ),
      (
        'Karl saved a post',
        'Bookmarked a post from Photoshoot Class.',
        '14h ago',
        Icons.bookmark,
        false,
      ),
      (
        'Ashton replied to a comment',
        'Replied on a shared post thread.',
        '1d ago',
        Icons.reply,
        false,
      ),
      (
        'Jade ashley liked 2 posts',
        'Reacted to your timeline posts.',
        '1d ago',
        Icons.favorite_border,
        false,
      ),
      (
        'Jerome sent a connection note',
        'Added you to his close circle.',
        '2d ago',
        Icons.people,
        false,
      ),
      (
        'King rex joined the thread',
        'Active in tonight\'s feed discussion.',
        '2d ago',
        Icons.notifications_active,
        false,
      ),
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return NotificationCard(
          title: item.$1,
          subtitle: item.$2,
          timeAgo: item.$3,
          icon: item.$4,
          isUnread: item.$5,
        );
      },
    );
  }
}
