import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qoutes_inspiration_app/Provider/Qoutes_provider.dart';
import 'package:qoutes_inspiration_app/Screens/Favourite_screen.dart';
import 'package:qoutes_inspiration_app/Widgets/Qoutes_Cardwidgets.dart';

// ✅ Drawer Widget
class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});
  final List<String> categories = const [
    "Success",
    "Life",
    "Dreams",
    "Wisdom",
    "Leadership",
    "Happiness",
    "Growth",
    "Perseverance",
    "Motivation",
    "Love",
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF1E1E1E)
          : Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            height: 120,
            padding: const EdgeInsets.only(left: 20, top: 50, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Categories',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close, color: Colors.white, size: 24),
                ),
              ],
            ),
          ),

          // Categories List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Consumer<QuoteProvider>(
                  builder: (context, quoteProvider, child) {
                    final count = quoteProvider
                        .getQuotesByCategory(category)
                        .length;
                    final isSelected =
                        quoteProvider.selectedCategory == category;
                    return GestureDetector(
                      onTap: () {
                        quoteProvider.setCategory(category);
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white.withOpacity(0.1)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              category,
                              style: TextStyle(
                                color: isSelected
                                    ? const Color(0xFFFF6B35)
                                    : Colors.white,
                                fontSize: 16,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                              ),
                            ),
                            Text(
                              count.toString(),
                              style: TextStyle(
                                color: isSelected
                                    ? const Color(0xFFFF6B35)
                                    : Colors.grey[400],
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // Favorites Button
          Consumer<QuoteProvider>(
            builder: (context, quoteProvider, child) {
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const FavoritesScreen(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.grey)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.favorite, color: Colors.white, size: 20),
                      const SizedBox(width: 15),
                      Text(
                        'Favorites (${quoteProvider.favorites.length})',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quote Generator',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: const DrawerWidget(),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: Consumer<QuoteProvider>(
        builder: (context, quoteProvider, child) {
          return SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Category indicator
                            Container(
                              margin: const EdgeInsets.only(bottom: 30),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF6366F1).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(
                                    0xFF8B5CF6,
                                  ).withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                quoteProvider.selectedCategory.isEmpty
                                    ? 'All Categories'
                                    : quoteProvider.selectedCategory,
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(
                                      color: const Color.fromARGB(
                                        255,
                                        85,
                                        88,
                                        255,
                                      ),
                                      fontWeight: FontWeight.w600,
                                    ),
                                textAlign: TextAlign.center,
                              ),
                            ),

                            // Quote display
                            Expanded(
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 500),
                                child: quoteProvider.isLoading
                                    ? const Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            CircularProgressIndicator(
                                              color: Color(0xFF8B5CF6),
                                            ),
                                            SizedBox(height: 16),
                                            Text('Finding inspiration...'),
                                          ],
                                        ),
                                      )
                                    : quoteProvider.currentQuote == null
                                    ? const Center(
                                        child: Text('No quote available'),
                                      )
                                    : QuoteCard(
                                        quote: quoteProvider.currentQuote!,
                                        key: ValueKey(
                                          quoteProvider.currentQuote!.text,
                                        ),
                                      ),
                              ),
                            ),

                            const SizedBox(height: 30),

                            // New Quote Button
                            SizedBox(
                              height: 56,
                              child: ElevatedButton(
                                onPressed: quoteProvider.isLoading
                                    ? null
                                    : () => quoteProvider.getRandomQuote(),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF8B5CF6),
                                  foregroundColor: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 0,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.refresh, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      'New Quote',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Action buttons
                            if (quoteProvider.currentQuote != null)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  _ActionButton(
                                    icon:
                                        quoteProvider.isFavorite(
                                          quoteProvider.currentQuote!,
                                        )
                                        ? Icons.favorite
                                        : Icons.favorite_outline,
                                    color:
                                        quoteProvider.isFavorite(
                                          quoteProvider.currentQuote!,
                                        )
                                        ? Colors.red
                                        : Colors.grey,
                                    onPressed: () {
                                      quoteProvider.toggleFavorite(
                                        quoteProvider.currentQuote!,
                                      );
                                    },
                                  ),
                                  _ActionButton(
                                    icon: Icons.share,
                                    color: Colors.grey,
                                    onPressed: () => quoteProvider.shareQuote(),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color.fromARGB(255, 124, 124, 124).withOpacity(0.2),
        ),
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: 28),
        onPressed: onPressed,
      ),
    );
  }
}

// ✅ Main Screen with Drawer
// class MainScreen extends StatelessWidget {
//   const MainScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Quote Generator'),
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: const Icon(Icons.menu),
//             onPressed: () => Scaffold.of(context).openDrawer(),
//           ),
//         ),
//         actions: [
//           Consumer<ThemeProvider>(
//             builder: (context, themeProvider, child) {
//               return IconButton(
//                 icon: Icon(
//                   themeProvider.themeMode == ThemeMode.dark
//                       ? Icons.light_mode
//                       : Icons.dark_mode,
//                 ),
//                 onPressed: () => themeProvider.toggleTheme(),
//               );
//             },
//           ),
//         ],
//       ),
//       drawer: const DrawerWidget(), // ✅ Custom Drawer Added
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       body: Consumer<QuoteProvider>(
//         builder: (context, quoteProvider, child) {
//           return SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // Category indicator
//                   Container(
//                     margin: const EdgeInsets.only(bottom: 30),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 20,
//                       vertical: 12,
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFF6B35).withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(25),
//                       border: Border.all(
//                         color: const Color(0xFFFF6B35).withOpacity(0.3),
//                       ),
//                     ),
//                     child: Text(
//                       quoteProvider.selectedCategory.isEmpty
//                           ? 'All Categories'
//                           : quoteProvider.selectedCategory,
//                       style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                         color: const Color(0xFFFF6B35),
//                         fontWeight: FontWeight.w600,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),

//                   // Quote display
//                   Expanded(
//                     child: AnimatedSwitcher(
//                       duration: const Duration(milliseconds: 500),
//                       child: quoteProvider.isLoading
//                           ? const Center(
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   CircularProgressIndicator(
//                                     color: Color(0xFFFF6B35),
//                                   ),
//                                   SizedBox(height: 16),
//                                   Text('Finding inspiration...'),
//                                 ],
//                               ),
//                             )
//                           : quoteProvider.currentQuote == null
//                           ? const Center(child: Text('No quote available'))
//                           : QuoteCard(
//                               quote: quoteProvider.currentQuote!,
//                               key: ValueKey(quoteProvider.currentQuote!.text),
//                             ),
//                     ),
//                   ),

//                   // New Quote Button
//                   const SizedBox(height: 30),
//                   SizedBox(
//                     height: 56,
//                     child: ElevatedButton(
//                       onPressed: quoteProvider.isLoading
//                           ? null
//                           : () => quoteProvider.getRandomQuote(),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFFFF6B35),
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         elevation: 0,
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: const [
//                           Icon(Icons.refresh, size: 20),
//                           SizedBox(width: 8),
//                           Text(
//                             'New Quote',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   // Action buttons row
//                   const SizedBox(height: 16),
//                   if (quoteProvider.currentQuote != null)
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         _ActionButton(
//                           icon:
//                               quoteProvider.isFavorite(
//                                 quoteProvider.currentQuote!,
//                               )
//                               ? Icons.favorite
//                               : Icons.favorite_outline,
//                           color:
//                               quoteProvider.isFavorite(
//                                 quoteProvider.currentQuote!,
//                               )
//                               ? Colors.red
//                               : Colors.grey,
//                           onPressed: () {
//                             quoteProvider.toggleFavorite(
//                               quoteProvider.currentQuote!,
//                             );
//                           },
//                         ),
//                         _ActionButton(
//                           icon: Icons.share,
//                           color: Colors.grey,
//                           onPressed: () => quoteProvider.shareQuote(),
//                         ),
//                       ],
//                     ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// ✅ Action Button Widget
// class _ActionButton extends StatelessWidget {
//   final IconData icon;
//   final Color color;
//   final VoidCallback onPressed;

//   const _ActionButton({
//     required this.icon,
//     required this.color,
//     required this.onPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 56,
//       height: 56,
//       decoration: BoxDecoration(
//         color: Theme.of(context).cardColor,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.grey.withOpacity(0.2)),
//       ),
//       child: IconButton(
//         onPressed: onPressed,
//         icon: Icon(icon, color: color),
//       ),
//     );
//   }
// }
