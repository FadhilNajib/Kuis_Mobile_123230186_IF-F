import 'package:flutter/material.dart';
import 'package:quiz_186/models/post.dart';
import 'package:quiz_186/screen/detail_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.builder(
        itemCount: dummyPosts.length,
        itemBuilder: (context,index){
            final post = dummyPosts[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: InkWell(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   ClipRRect(
                     borderRadius : BorderRadius.circular(8),
                    child: Image.network(
                      post.imageUrl,
                      
                      width: 100,
                      height:140,
                      fit: BoxFit.contain,
                    )
                   ),
                   const SizedBox(width: 15,),
                   Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${post.title}",
                      style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        "${post.content}",
                        style: TextStyle(
                            fontSize: 18,
                            ),
                      ),
                      IconButton(onPressed: (){},  
                      icon: Text("Upvote : ${post.upvotes}"), color: Colors.blueGrey,),
                       IconButton(onPressed: (){},  
                      icon: Text("downvote : ${post.downvotes}"), color: Colors.blueGrey,),
                      IconButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(post: post,)));
                      }, 
                      icon: Icon(Icons.comment)
                      )
                    ]
                   ))
                  ],

                ),
                ),
                
              ),
            );
        }
        
        ));
  }
}