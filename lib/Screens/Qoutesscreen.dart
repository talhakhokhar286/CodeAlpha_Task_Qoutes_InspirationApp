import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qoutes_inspiration_app/Provider/Qoutes_provider.dart';

class QuotesScreen extends StatelessWidget {
  const QuotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Quotes",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      // drawer: const widgetdrawwer(),
      body: Consumer<QuoteProvider>(
        builder: (context, provider, child) {
          final quotes = provider.quotes;

          if (quotes.isEmpty) {
            return const Center(
              child: Text("No quotes available."),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: quotes.length,
            itemBuilder: (context, index) {
              final q = quotes[index];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(
                    q.text,
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    "- ${q.author}",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
