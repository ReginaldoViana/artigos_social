import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../cubit/post_cubit.dart';
import 'login_screen.dart';
import 'comments_screen.dart';
import 'create_post_screen.dart';
import 'article_detail_screen.dart';

class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostCubit, PostState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Artigos Social'),
            actions: [
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
                builder: (context) => Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: const CreatePostScreen(),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, PostState state) {
    if (state is PostInitial) {
      context.read<PostCubit>().loadPosts();
      return const Center(child: CircularProgressIndicator());
    } else if (state is PostLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is PostLoaded) {
      return RefreshIndicator(
        onRefresh: () => context.read<PostCubit>().loadPosts(),
        child: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: state.posts.length + 1,
          itemBuilder: (context, index) {
            if (index == state.posts.length) {
              return _buildLoadMoreButton(context, state);
            }
            final post = state.posts[index];
            return Card(
              elevation: 2,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(post.author),
                    subtitle: Text(post.date),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ArticleDetailScreen(post: post),
                        ),
                      );
                    },
                    child: Hero(
                      tag: 'post-image-${post.id}',
                      child: ClipRRect(
                        child: AspectRatio(
                          aspectRatio: 16 / 9,
                          child: CachedNetworkImage(
                            imageUrl: post.imageUrl,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                            errorWidget: (context, url, error) => const Icon(
                              Icons.error,
                              size: 40,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.title,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          post.content,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.favorite,
                                color: post.isLiked ? Colors.red : Colors.grey,
                              ),
                              onPressed: () {
                                context.read<PostCubit>().toggleLike(post.id);
                              },
                            ),
                            Text('${post.likes}'),
                            const SizedBox(width: 16),
                            IconButton(
                              icon: const Icon(Icons.comment),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CommentsScreen(
                                        postId: post.id,
                                        postTitle: post.title,
                                        comments: []),
                                  ),
                                );
                              },
                            ),
                            Text('${post.comments}'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    } else if (state is PostError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 60,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              state.message,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.read<PostCubit>().loadPosts(),
              child: const Text('Tentar Novamente'),
            ),
          ],
        ),
      );
    }
    return const SizedBox();
  }

  Widget _buildLoadMoreButton(BuildContext context, PostLoaded state) {
    if (!state.hasMore) {
      return const SizedBox(height: 16);
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: ElevatedButton(
          onPressed: () => context.read<PostCubit>().loadMorePosts(),
          child: const Text('Carregar Mais'),
        ),
      ),
    );
  }
}
