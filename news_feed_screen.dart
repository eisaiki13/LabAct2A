import 'package:material_ui/material_ui.dart';
import '../widgets/news_feed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<Map<String, Object>> posts = [
    {
      'userName': 'Shiela Cruz',
      'postContent': 'Hi guys! This is my first flutter app!.',
      'numOfLikes': 100,
      'hasImage': false,
      'date': 'October 11',
    },
    {
      'userName': 'Neil Alejaga',
      'postContent': 'Good morning everyone! Have a great day ahead.',
      'numOfLikes': 200,
      'hasImage': false,
      'date': 'December 2',
    },
    {
      'userName': 'Kerwin Noha',
      'postContent': 'Follow niyo ako guys hehe.',
      'numOfLikes': 54,
      'hasImage': true,
      'date': 'December 5',
    },
    {
      'userName': 'Vincent Carlos',
      'postContent': 'My idol, Kerwin Noha!',
      'numOfLikes': 89,
      'hasImage': false,
      'date': 'December 8',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsFeedCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          hasImage: post['hasImage'] as bool,
          date: post['date'] as String,
          profileImageAsset: switch (post['userName']) {
            'Kerwin Noha' => 'assets/fonts/icons/images/kerwin noha.jpg',
            'Shiela Cruz' => 'assets/fonts/icons/images/shiela.jpg',
            'Vincent Carlos' => 'assets/fonts/icons/images/vincent.jpg',
            'Neil Alejaga' => 'assets/fonts/icons/images/neil.jpeg',
            _ => null,
          },
          postImageAsset: post['userName'] == 'Kerwin Noha'
              ? 'assets/fonts/icons/images/kerwin noha.jpg'
              : null,
        );
      },
    );
  }
}