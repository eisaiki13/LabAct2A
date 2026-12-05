## Run the application

This is a Flutter project. From the workspace root, run:

```powershell
cd .\cruz_mobprog
flutter pub get
flutter run -d chrome
```

Alternatively, open the workspace in VS Code and use **Run > Start Debugging** with the
**Cruz MobProg (Chrome)** configuration.

## Discussion
To manage posts and notifications efficiently, the application separates data from UI presentation by using structured collections and reusable widgets rather than hardcoding repetitive layouts. In NewsFeedScreen, posts containing user names, content, like counts, dates, and boolean image flags are stored in a list of maps and rendered dynamically through ListView.builder into modular NewsFeedCard components. Similarly, notification entries are encapsulated into a reusable notification item widget inside NotificationScreen, while HomeScreen coordinates state centrally using _selectedIndex and a PageController so the AppBar title, active screen, and BottomNavigationBar stay synchronized. Shared constants in constants.dart, custom text widgets, and flutter_screenutil sizing methods further ensure consistent styling and responsive scaling across the interface.
All five enhancements were accomplished by updating the application's core screens and constants: dynamic posts with varying likes, dates, and placeholder toggles were added to the newsfeed; a dynamic AppBar title was mapped to the active navigation index; additional tabs for notifications and profile were integrated into the bottom navigation bar; the app was rebranded as CruzConnect; and constants.dart was customized with a cohesive navy-blue-centered color palette. During implementation, several challenges arose, including an invalid SDK import in main.dart, class and file naming mismatches between CustomFont and CustomText that caused undefined method errors, syntax errors when declaring a constant list inside a const widget constructor, and strict Dart type-checking errors when passing Object? map values into typed widget parameters. These issues were resolved by correcting the Material package import, standardizing widget and import names to CustomText, declaring the post dataset as static const List>, and explicitly casting map values to String, int, and bool.