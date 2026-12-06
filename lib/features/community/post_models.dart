class PostComment {
  final String author;
  final String text;
  final String time;

  PostComment({
    required this.author,
    required this.text,
    required this.time,
  });
}

class CommunityPost {
  final String author;
  final String location;
  final String time;
  final String content;
  final String mediaType;
  final String filePath;
  final String fileName;
  int supportCount;
  int loveCount;
  int prideCount;
  int clapCount;
  String userReaction;
  final List<PostComment> comments;

  CommunityPost({
    required this.author,
    required this.location,
    required this.time,
    required this.content,
    required this.mediaType,
    this.filePath = '',
    this.fileName = '',
    this.supportCount = 0,
    this.loveCount = 0,
    this.prideCount = 0,
    this.clapCount = 0,
    this.userReaction = '',
    required this.comments,
  });
}
