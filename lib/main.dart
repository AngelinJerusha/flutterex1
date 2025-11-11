import 'package:flutter/material.dart';

void main() => runApp(const QuotesLabApp());

class QuotesLabApp extends StatelessWidget {
  const QuotesLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive Quotes App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const QuotesHome(),
    );
  }
}

class Quote {
  final String text;
  final String author;
  final List<String> tags;
  bool isFav;
  Quote({
    required this.text,
    required this.author,
    this.tags = const [],
    this.isFav = false,
  });
}

class QuotesHome extends StatefulWidget {
  const QuotesHome({super.key});

  @override
  State<QuotesHome> createState() => _QuotesHomeState();
}

class _QuotesHomeState extends State<QuotesHome> {
  int _tabIndex = 0;

  final List<Quote> _quotes = [
    Quote(text: "The only way to do great work is to love what you do.", author: "Steve Jobs", tags: ["work","passion"]),
    Quote(text: "In the middle of difficulty lies opportunity.", author: "Albert Einstein", tags: ["growth","mindset"]),
    Quote(text: "What you do today can improve all your tomorrows.", author: "Ralph Marston", tags: ["motivation"]),
    Quote(text: "Dream big and dare to fail.", author: "Norman Vaughan", tags: ["dreams","risk"]),
    Quote(text: "We are what we repeatedly do. Excellence, then, is not an act, but a habit.", author: "Will Durant", tags: ["habits","excellence"]),
  ];

  void _toggleFav(Quote q) => setState(() => q.isFav = !q.isFav);
  void _shuffleQuotes() => setState(_quotes.shuffle);

  @override
  Widget build(BuildContext context) {
    // Using MediaQuery for responsive design
    final screenWidth = MediaQuery.of(context).size.width;
    final orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Experiment 2 — Responsive Quotes App'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Determine layout type based on width
          final width = constraints.maxWidth;
          final crossAxisCount = width < 600 ? 1 : width < 1000 ? 2 : 4;

          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: _tabIndex == 0
                ? _buildListView()
                : GridView.builder(
                    itemCount: _quotes.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: orientation == Orientation.portrait ? 1 : 2,
                    ),
                    itemBuilder: (context, i) {
                      final q = _quotes[i];
                      return QuoteGridTile(
                        quote: q,
                        onFavToggle: () => _toggleFav(q),
                      );
                    },
                  ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _shuffleQuotes,
        child: const Icon(Icons.shuffle),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.view_list), label: 'List View'),
          NavigationDestination(icon: Icon(Icons.grid_view), label: 'Grid View'),
        ],
      ),
      bottomSheet: Container(
        color: Colors.indigo.shade50,
        height: 40,
        alignment: Alignment.center,
        child: Text(
          "Screen width: ${screenWidth.toStringAsFixed(0)} px • Orientation: ${orientation.name}",
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      itemCount: _quotes.length,
      itemBuilder: (context, i) {
        final q = _quotes[i];
        return QuoteCard(
          quote: q,
          trailing: IconButton(
            icon: Icon(q.isFav ? Icons.favorite : Icons.favorite_border),
            onPressed: () => _toggleFav(q),
          ),
        );
      },
    );
  }
}

class QuoteCard extends StatelessWidget {
  final Quote quote;
  final Widget? trailing;
  const QuoteCard({super.key, required this.quote, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(radius: 22, child: Text(quote.author[0])),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(quote.author, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('"${quote.text}"'),
                    ],
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
            const SizedBox(height: 10),
            Wrap(spacing: 8, children: quote.tags.map((t) => Chip(label: Text(t))).toList()),
          ],
        ),
      ),
    );
  }
}

class QuoteGridTile extends StatelessWidget {
  final Quote quote;
  final VoidCallback onFavToggle;
  const QuoteGridTile({super.key, required this.quote, required this.onFavToggle});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onFavToggle,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.format_quote),
                  const SizedBox(width: 6),
                  Expanded(child: Text(quote.author, style: const TextStyle(fontWeight: FontWeight.bold))),
                  Icon(quote.isFav ? Icons.favorite : Icons.favorite_border),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    '"${quote.text}"',
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
