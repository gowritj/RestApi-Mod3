import 'package:flutter/material.dart';
import 'package:module/provider/PostProvider.dart';
import 'package:provider/provider.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  void initState() {
    super.initState();
    Provider.of<PostProvider>(context, listen: false).fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post App'),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.refresh))],
        actionsPadding: EdgeInsets.all(8),
      ),
      body: SafeArea(
        child: Consumer<PostProvider>(
          builder: (context, value, child) {
            return ListView.builder(
              itemCount: PostProvider().posts.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text('Post Title $index'),
                    subtitle: Text('This is the body of post number $index.'),
                    trailing: PopupMenuButton(
                      itemBuilder: (context) => [
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
