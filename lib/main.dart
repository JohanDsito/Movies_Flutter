import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Palette
const kRed = Color(0xFFE63946);
const kGrayLight = Color(0xFFF5F5F5);
const kTextDark = Color(0xFF1E1E1E);

void main() {
  runApp(const MoviesApp());
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.light(useMaterial3: true);
    return MaterialApp(
      title: 'Movies',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: kRed),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: kTextDark,
          elevation: 0,
          centerTitle: false,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).copyWith(
          headlineMedium: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: kTextDark,
          ),
          headlineSmall: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: kTextDark,
          ),
          titleMedium: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: kTextDark,
          ),
          bodyMedium: const TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ),
      home: const ExploreScreen(),
    );
  }
}

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const _poster1 =
      'https://m.media-amazon.com/images/M/MV5BMjA1Nzk0OTM2OF5BMl5BanBnXkFtZTgwNjU2NjEwMDE@._V1_FMjpg_UX1000_.jpg';
  static const _poster2 =
      'https://upload.wikimedia.org/wikipedia/en/8/80/The_Irishman_poster.jpg';
  static const _thumbs = [
    'https://picsum.photos/seed/thumb1/800/600',
    'https://picsum.photos/seed/thumb2/800/600',
    'https://picsum.photos/seed/thumb3/800/600',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            alignment: Alignment.center,
            child: const TextField(
              style: TextStyle(fontSize: 16, color: Color(0xFF1A1A1A)),
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(
                  color: Color(0xFFB0B0B0),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
                suffixIcon: Icon(
                  Icons.search,
                  color: Color.fromARGB(255, 255, 0, 0),
                ),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: SingleChildScrollView(
            padding: EdgeInsets.zero,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  const Text(
                    'Explore',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 40,
                      fontWeight: FontWeight.w400,
                      color: Color.fromARGB(255, 6, 11, 71),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Top Movies',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Color.from(
                        alpha: 1,
                        red: 0.047,
                        green: 0.027,
                        blue: 0.325,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 66,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        final days = const [
                          {'day': 'Th', 'date': '15'},
                          {'day': 'Fri', 'date': '16'},
                          {'day': 'Sat', 'date': '17'},
                          {'day': 'Sun', 'date': '18'},
                          {'day': 'Mon', 'date': '19'},
                        ];
                        final d = days[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: _DayChip(
                            day: d['day']!,
                            date: d['date']!,
                            selected: d['date'] == '16',
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 260,
                    child: PageView.builder(
                      controller: PageController(viewportFraction: 0.58),
                      padEnds: false,
                      pageSnapping: true,
                      physics: const PageScrollPhysics(),
                      allowImplicitScrolling: true,
                      itemBuilder: (context, index) {
                        final posters = const [
                          _poster1,
                          _poster2,
                          _poster1,
                          _poster2,
                        ];
                        final img = posters[index % posters.length];
                        return Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: _MovieCard(
                            imageUrl: img,
                            onTap: () => _openDetail(
                              context,
                              imageUrl: img,
                              title: 'HER',
                            ),
                            tag: 'poster-$index',
                          ),
                        );
                      },
                      itemCount: 8,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Trailers',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 80,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (c, i) => Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 120,
                            height: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 8,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Image.network(
                                _thumbs[i % _thumbs.length],
                                width: 120,
                                height: 80,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stack) =>
                                    Container(color: const Color(0xFFF5F5F5)),
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.play_circle_fill,
                            color: Colors.white,
                            size: 30,
                          ),
                        ],
                      ),
                      separatorBuilder: (c, i) => const SizedBox(width: 12),
                      itemCount: 6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openDetail(
    BuildContext context, {
    required String imageUrl,
    required String title,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MovieDetailScreen(imageUrl: imageUrl, title: title),
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  final String day;
  final String date;
  final bool selected;
  const _DayChip({
    required this.day,
    required this.date,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = selected ? const Color(0xFFE50914) : const Color(0xFFF5F5F5);
    final fg = selected ? Colors.white : const Color(0xFF1A1A1A);
    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        boxShadow: selected
            ? const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ]
            : null,
      ),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day,
            style: TextStyle(
              color: selected ? Colors.white : const Color(0xFF6C6C6C),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: TextStyle(
              color: fg,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _MovieCard extends StatefulWidget {
  final String imageUrl;
  final VoidCallback onTap;
  final String tag;
  const _MovieCard({
    required this.imageUrl,
    required this.onTap,
    required this.tag,
  });

  @override
  State<_MovieCard> createState() => _MovieCardState();
}

class _MovieCardState extends State<_MovieCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _hover ? 1.03 : 1.0,
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          child: Container(
            width: 180,
            height: 260,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: _hover ? Colors.black26 : Colors.black12,
                  blurRadius: _hover ? 14 : 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                widget.imageUrl,
                width: 180,
                height: 260,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PosterCard extends StatelessWidget {
  final String imageUrl;
  final VoidCallback onTap;
  final String tag;
  const _PosterCard({
    required this.imageUrl,
    required this.onTap,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Hero(
        tag: tag,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.08),
                blurRadius: 16,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: Image.network(imageUrl, width: 180, fit: BoxFit.cover),
            ),
          ),
        ),
      ),
    );
  }
}

class MovieDetailScreen extends StatelessWidget {
  final String imageUrl;
  final String title;
  const MovieDetailScreen({
    super.key,
    required this.imageUrl,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final headerH = size.height * 0.50; // imagen principal casi la mitad
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Background poster header
            Positioned.fill(
              child: Column(
                children: [
                  SizedBox(
                    height: headerH,
                    child: Stack(
                      children: [
                        Hero(
                          tag: imageUrl.contains('poster1')
                              ? 'poster1'
                              : 'poster2',
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(35),
                              bottomRight: Radius.circular(35),
                            ),
                            child: Image.network(
                              imageUrl,
                              width: double.infinity,
                              height: headerH,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        // Gradient overlay for readability
                        Positioned.fill(
                          child: IgnorePointer(
                            ignoring: true,
                            child: Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.center,
                                  colors: [
                                    Color.fromRGBO(0, 0, 0, 0.25),
                                    Color.fromRGBO(0, 0, 0, 0.0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 16,
                          top: 16,
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ),
                        ),
                        // Info card superpuesta a la imagen
                        Positioned(
                          left: 20,
                          right: 20,
                          bottom: 5,
                          child: _InfoCard(title: title),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TweenAnimationBuilder<double>(
                        duration: const Duration(milliseconds: 450),
                        tween: Tween(begin: 0, end: 1),
                        builder: (context, value, child) => Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, (1 - value) * 16),
                            child: child!,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 22),
                            const SizedBox(height: 18),
                            const Text(
                              'Plot Summary',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              child: Text(
                                'In a near future, a lonely writer develops an unlikely relationship with an operating system designed to meet his every need.',
                                textAlign: TextAlign.justify,
                                style: TextStyle(
                                  color: Color(0xFF4A4A4A),
                                  height: 1.5,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 8,
                              runSpacing: 10,
                              children: const [
                                _GenreChip('Drama'),
                                _GenreChip('Romance'),
                                _GenreChip('Thriller'),
                                _GenreChip('Sci‑Fi'),
                              ],
                            ),
                            const SizedBox(height: 22),
                            // Card de Cast
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 15,
                                    offset: Offset(0, 8),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 14,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Cast',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    height: 92,
                                    child: ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (c, i) => Column(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(2),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.white,
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Colors.black12,
                                                  blurRadius: 5,
                                                  offset: Offset(0, 2),
                                                ),
                                              ],
                                              border: Border.all(
                                                color: Colors.white,
                                                width: 2,
                                              ),
                                            ),
                                            child: const CircleAvatar(
                                              radius: 30,
                                              backgroundImage: NetworkImage(
                                                'https://picsum.photos/seed/avatar/300/300',
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          SizedBox(
                                            width: 80,
                                            child: Text(
                                              const [
                                                'Joaquin Phoenix',
                                                'Spike Jonze',
                                                'Scarlett Johansson',
                                                'Rooney Mara',
                                                'Olivia Wilde',
                                                'Amy Adams',
                                              ][i % 6],
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                color: Color(0xFF5A5A5A),
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      separatorBuilder: (c, i) =>
                                          const SizedBox(width: 10),
                                      itemCount: 6,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 26),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  const _InfoCard({required this.title});

  @override
  Widget build(BuildContext context) {
    const imdbGold = Color(0xFFFFD700);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: imdbGold,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: const Text(
                  'IMDb',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, color: Colors.amber, size: 14),
              SizedBox(width: 2),
              Icon(Icons.star, color: Colors.amber, size: 14),
              SizedBox(width: 2),
              Icon(Icons.star, color: Colors.amber, size: 14),
              SizedBox(width: 2),
              Icon(Icons.star_half, color: Colors.amber, size: 14),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE5E5E5)),
                    color: Colors.white,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: _InfoRow(label: 'Year', value: '2013'),
                      ),
                      SizedBox(width: 10),
                      SizedBox(
                        height: 28,
                        child: VerticalDivider(
                          thickness: 1,
                          color: Color(0xFFE5E5E5),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _InfoRow(label: 'Type', value: 'Drama'),
                      ),
                      SizedBox(width: 10),
                      SizedBox(
                        height: 28,
                        child: VerticalDivider(
                          thickness: 1,
                          color: Color(0xFFE5E5E5),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _InfoRow(label: 'Hour', value: '2h 6min'),
                      ),
                      SizedBox(width: 10),
                      SizedBox(
                        height: 28,
                        child: VerticalDivider(
                          thickness: 1,
                          color: Color(0xFFE5E5E5),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _InfoRow(
                          label: 'Director',
                          value: 'Spike Jonze',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF9E9E9E))),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}

// Eliminado: _DetailsCard (contenido movido a la tarjeta principal)

class _GenreChip extends StatelessWidget {
  final String text;
  const _GenreChip(this.text);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF5A5A5A),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
