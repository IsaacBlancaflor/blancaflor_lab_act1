# blancaflor_mobprog

This lab was an easy experience overall, since most of the work was replicating the given code and applying the enhancements. My main struggle was with the dependencies. I had to add flutter_screenutil and edit pubspec.yaml carefully, because the indentation has to be exact and declaring an assets folder or font file that doesn't exist causes build errors. I also had to fix small inconsistencies, such as custom_text.dart being imported as custom_font.dart.

The other challenge was the placeholder and image enhancement. I replaced the plain Placeholder with the Image class and made it dynamic by keeping the hasImage flag and adding an optional imagePath in newsfeed_card.dart. An if (hasImage) condition decides whether the image area is built, so posts without images show text only. The image loads with Image.asset or Image.network, and an errorBuilder falls back to the Placeholder if the image is missing. For the other enhancements, I used a CircleAvatar for the profile picture and moved the like, comment and share buttons into reusable widgets (ActionButton and LikeButton).

