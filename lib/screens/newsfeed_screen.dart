import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 10),
      children: const [
        NewsfeedCard(
          userName: 'John Allen',
          postContent: 'Ganda dito kasing ganda nung nag post sa ilalim ko',
          date: '10 mins ago',
          numOfLikes: 54,
          postImageUrl: 'https://picsum.photos/id/870/200/300?grayscale&blur=2',
        ),
        NewsfeedCard(
          userName: 'Cyrus II Robles',
          postContent: 'Definition of peace',
          date: '28 mins ago',
          numOfLikes: 138,
          postImageUrl: 'https://picsum.photos/200/300?grayscale',
        ),
        NewsfeedCard(
          userName: 'Cyrus III Robles',
          postContent: 'Tara hiking!',
          date: '1 hour ago',
          numOfLikes: 96,
          postImageUrl: 'https://picsum.photos/seed/picsum/200/300',
        ),
        NewsfeedCard(
          userName: 'Jerrymie',
          postContent: 'Drizzy Drake',
          date: '2 hours ago',
          numOfLikes: 72,
          postImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
        ),
        NewsfeedCard(
          userName: 'Sophia',
          postContent: '🤒🤮🤮',
          date: '3 hours ago',
          numOfLikes: 184,
          postImageUrl: null,
        ),
        NewsfeedCard(
          userName: 'Karl',
          postContent: 'Photoshoot Class',
          date: '4 hours ago',
          numOfLikes: 65,
          postImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        ),
        NewsfeedCard(
          userName: 'Ashton',
          postContent: 'shared post from John Allen',
          date: '6 hours ago',
          numOfLikes: 241,
          postImageUrl: 'https://picsum.photos/id/870/200/300?grayscale&blur=2',
        ),
        NewsfeedCard(
          userName: 'Jade ashley',
          postContent: 'Miss kona sya 😃',
          date: 'Yesterday',
          numOfLikes: 119,
          postImageUrl: null,
        ),
        NewsfeedCard(
          userName: 'Jerome',
          postContent: 'alipin ni jazmine',
          date: 'Yesterday',
          numOfLikes: 88,
          postImageUrl: null,
        ),
        NewsfeedCard(
          userName: 'King rex',
          postContent: 'tara shot 🍺🍻',
          date: 'December 1, 2026',
          numOfLikes: 420,
          postImageUrl: null,
        ),
      ],
    );
  }
}
