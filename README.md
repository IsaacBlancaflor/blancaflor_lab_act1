# blancaflor_mobprog

This lab was an easy experience overall, since most of the work was replicating the given code and applying the enhancements. My main struggle was with the dependencies. I had to add flutter_screenutil and edit pubspec.yaml carefully, because the indentation has to be exact and declaring an assets folder or font file that doesn't exist causes build errors. I also had to fix small inconsistencies, such as custom_text.dart being imported as custom_font.dart.

The other challenge was the placeholder and image enhancement. I replaced the plain Placeholder with the Image class and made it dynamic by keeping the hasImage flag and adding an optional imagePath in `post_card.dart`. An if (hasImage) condition decides whether the image area is built, so posts without images show text only. The image loads with Image.asset or Image.network, and an errorBuilder falls back to the Placeholder if the image is missing. For the other enhancements, I used a CircleAvatar for the profile picture and moved the like, comment and share buttons into reusable widgets (ActionButton and LikeButton).

## Lab Activity 2: Discussion

The app now uses one reusable data pattern for dynamic posts: each post supplies a name, date, like count, content, avatar, and optional image in a `PostCard`. `NewsFeedScreen` builds a 10-item list from that model, which keeps scrolling and layout consistent. Posts with `hasImage` set to `true` render an image, while posts without an image do not display a placeholder area.

The notification screen uses a `ChangeNotifier` with the Provider package to manage 20 notifications. The notification list is generated in one place and reused inside a scrollable `ListView`, while each notification has a separate reusable widget. Tapping a notification marks it as read and the Mark All button updates the provider state for all entries.

Enhancements completed:

- Added a purple-and-violet color palette in `constants.dart`.
- Changed the application name to **Blancaflor Connect**.
- Added dynamic, tab-specific AppBar titles.
- Added Friends and Profile items to the bottom navigation.
- Added 10 posts with dates, like counts, avatars, and optional images/placeholders.
- Added 20 generated notifications with unread/read behavior.

The main challenge was keeping the navigation and AppBar synchronized. This was addressed with one `_selectedIndex` value that controls both the `PageController` and the title list. The other challenge was making notification and post UI reusable; I addressed this by separating `CustomInfo` and `PostCard` widgets from their screen-level lists.

## Lab Activity 3A: Discussion

The profile screen reuses the `PostCard` widget already used by the news feed, so profile posts keep the same layout and actions without duplicating the post UI. The reusable `CustomButton` handles the Follow/Following action, and `CustomInfo` keeps notification rows separate from notification state and list management. The profile’s About, Posts, and Photos tabs keep each type of information organized; the Photos tab uses a `GridView`.

The main challenge was integrating multiple image sources while keeping the screens usable when an image is unavailable. I handled asset paths and network URLs separately and added safe fallbacks for empty or failed images. Another challenge was fitting the profile tabs into the existing page navigation. I placed the profile screen in the existing `PageView` and used a bounded tab view so its tabs can scroll independently. Reusing the existing post widget and keeping notification state in its provider also made the new screen easier to maintain.
