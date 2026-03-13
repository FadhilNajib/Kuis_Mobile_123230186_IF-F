import 'package:flutter/material.dart';
import 'package:quiz_186/models/post.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.post});
  final Post post;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Post Detail"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.post.imageUrl,
              width: double.infinity,
              height: 300,
              fit: BoxFit.contain,
            ),
            Padding(padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  Text(
                    "${widget.post.username}",
                     style: const TextStyle(
                        fontStyle: FontStyle.italic),
                  ),
                   const SizedBox(height: 4),
                  Text(
                    "${widget.post.title}",
                     style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "${widget.post.content}",
                     style: const TextStyle(
                        ),
                  ),

                   const SizedBox(height: 4),

                   Text(
                    "${widget.post.comments.join(" ")}",
                     style: const TextStyle(
                      fontSize: 18 ),
                  ),


              ],
            ),
            )
          ],
        ),
      ),
    );
  }
}