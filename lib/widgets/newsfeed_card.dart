import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/constants.dart';
import 'package:corpuz_comprog1/widgets/custom_text.dart';

class NewsfeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? avatarUrl;
  final String? avatarAssetUrl;
  final String? postImageUrl;
  final String? postImageAssetUrl;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.avatarUrl,
    this.avatarAssetUrl,
    this.postImageUrl,
    this.postImageAssetUrl,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasImage =
        postImageUrl != null && postImageUrl!.trim().isNotEmpty;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Card(
          color: lpDarkPlum,
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: lpWineBerry.withValues(alpha: 0.75),
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Post Header
                Row(
                  children: [
                    _DefaultAvatar(
                      imageUrl: avatarUrl,
                      assetUrl: avatarAssetUrl,
                      radius: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: userName,
                            fontSize: 15,
                            color: lpSoftBlush,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Frutiger',
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              CustomText(
                                text: date,
                                fontSize: 12,
                                color: lpWarmAmber.withValues(alpha: 0.85),
                                fontFamily: 'Frutiger',
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.public,
                                size: 14,
                                color: lpWarmAmber.withValues(alpha: 0.85),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: lpSoftBlush),
                  ],
                ),

                const SizedBox(height: 12),

                // Post Text
                CustomText(
                  text: postContent,
                  fontSize: hasImage ? 14 : 15,
                  color: lpSoftBlush,
                  fontFamily: 'Frutiger',
                ),

                // Image (only shown when postImageUrl is non-empty)
                if (hasImage ||
                    (postImageAssetUrl != null &&
                        postImageAssetUrl!.trim().isNotEmpty)) ...[
                  const SizedBox(height: 12),
                  _PostImage(
                    imageUrl: postImageUrl,
                    assetUrl: postImageAssetUrl,
                  ),
                ],

                const SizedBox(height: 12),
                Divider(height: 1, color: lpWineBerry),

                // Like & Comment Action Row
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.thumb_up,
                          size: 18,
                          color: lpWarmAmber,
                        ),
                        label: CustomText(
                          text: '$numOfLikes',
                          fontSize: 13,
                          color: lpSoftBlush,
                          fontFamily: 'Frutiger',
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.comment,
                          size: 18,
                          color: lpRoseCrimson,
                        ),
                        label: CustomText(
                          text: 'Comment',
                          fontSize: 13,
                          color: lpSoftBlush,
                          fontFamily: 'Frutiger',
                        ),
                      ),
                    ],
                  ),
                ),

                Divider(height: 1, color: lpWineBerry),
                const SizedBox(height: 12),

                // Write a comment bar
                Row(
                  children: [
                    const _DefaultAvatar(radius: 16),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 38,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        alignment: Alignment.centerLeft,
                        decoration: BoxDecoration(
                          color: lpDeepIndigo,
                          borderRadius: BorderRadius.circular(19),
                          border: Border.all(color: lpWineBerry),
                        ),
                        child: CustomText(
                          text: 'Write a comment...',
                          fontSize: 13,
                          color: lpSoftBlush.withValues(alpha: 0.65),
                          fontFamily: 'Frutiger',
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                CustomText(
                  text: 'View all comments',
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: lpWarmAmber,
                  fontFamily: 'Frutiger',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PostImage extends StatelessWidget {
  final String? imageUrl;
  final String? assetUrl;

  const _PostImage({this.imageUrl, this.assetUrl});

  @override
  Widget build(BuildContext context) {
    final String? resolvedAsset =
        assetUrl != null && assetUrl!.trim().isNotEmpty ? assetUrl : null;
    final String? resolvedNetwork =
        imageUrl != null && imageUrl!.trim().isNotEmpty ? imageUrl : null;

    if (resolvedAsset == null && resolvedNetwork == null) {
      return const SizedBox.shrink();
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: resolvedAsset != null
            ? Image.asset(
                resolvedAsset,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              )
            : Image.network(
                resolvedNetwork!,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: lpDeepIndigo,
                    child: const Center(
                      child: CircularProgressIndicator(color: lpWarmAmber),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox.shrink();
                },
              ),
      ),
    );
  }
}

class _DefaultAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? assetUrl;
  final double radius;

  const _DefaultAvatar({this.imageUrl, this.assetUrl, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    final bool hasAvatar = imageUrl != null && imageUrl!.trim().isNotEmpty;
    final bool hasAsset = assetUrl != null && assetUrl!.trim().isNotEmpty;

    return CircleAvatar(
      radius: radius,
      backgroundColor: lpWineBerry,
      backgroundImage: hasAsset
          ? AssetImage(assetUrl!)
          : hasAvatar
          ? NetworkImage(imageUrl!)
          : null,
      child: !hasAsset && !hasAvatar
          ? Icon(Icons.person, size: radius * 1.25, color: lpSoftBlush)
          : null,
    );
  }
}
