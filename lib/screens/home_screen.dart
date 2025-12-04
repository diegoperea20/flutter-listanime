import 'package:flutter/material.dart';
import '../models/anime.dart';
import '../services/anime_service.dart';
import '../theme/app_theme.dart';
import '../widgets/anime_card.dart';
import '../widgets/search_header.dart';
import '../widgets/filter_widget.dart';
import '../widgets/footer_widget.dart';
import 'anime_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Anime>> _animesFuture;
  List<Anime> _allAnimes = [];
  List<Anime> _filteredAnimes = [];
  int _currentPage = 1;
  final int _itemsPerPage = 20;

  @override
  void initState() {
    super.initState();
    _animesFuture = _loadAnimes();
  }

  Future<List<Anime>> _loadAnimes() async {
    try {
      final animes = await AnimeService.getAllAnimes();
      setState(() {
        _allAnimes = animes;
        _filteredAnimes = animes;
      });
      return animes;
    } catch (e) {
      throw Exception('Error al cargar los animes: $e');
    }
  }

  void _handleSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredAnimes = _allAnimes;
        _currentPage = 1;
      });
    }
  }

  void _handleAnimeSelected(Anime anime) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AnimeDetailScreen(anime: anime),
      ),
    );
  }

  void _handleFilterChanged(List<Anime> filtered) {
    setState(() {
      _filteredAnimes = filtered;
      _currentPage = 1;
    });
  }

  int get _totalPages =>
      (_filteredAnimes.length / _itemsPerPage).ceil().toInt();

  List<Anime> get _paginatedAnimes {
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;
    return _filteredAnimes.sublist(
      startIndex,
      endIndex > _filteredAnimes.length ? _filteredAnimes.length : endIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Anime>>(
        future: _animesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppTheme.primaryColor,
                ),
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: AppTheme.textSecondaryColor,
                    size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${snapshot.error}',
                    style: const TextStyle(
                      color: AppTheme.textSecondaryColor,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _animesFuture = _loadAnimes();
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                    ),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              SearchHeader(
                onSearch: _handleSearch,
                onAnimeSelected: _handleAnimeSelected,
                allAnimes: _allAnimes,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      FilterWidget(
                        allAnimes: _allAnimes,
                        onFilterChanged: _handleFilterChanged,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: Text(
                          'Listanimes',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      if (_filteredAnimes.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            'No se encontraron animes',
                            style: TextStyle(
                              color: AppTheme.textSecondaryColor,
                              fontSize: 16,
                            ),
                          ),
                        )
                      else
                        _buildAnimeGrid(),
                      if (_totalPages > 1) _buildPagination(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              const FooterWidget(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAnimeGrid() {
    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount;

    if (screenWidth >= 1080) {
      crossAxisCount = 5;
    } else if (screenWidth >= 768) {
      crossAxisCount = 4;
    } else if (screenWidth >= 480) {
      crossAxisCount = 3;
    } else if (screenWidth >= 320) {
      crossAxisCount = 2;
    } else {
      crossAxisCount = 1;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: 0.7,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemCount: _paginatedAnimes.length,
        itemBuilder: (context, index) {
          return AnimeCard(
            anime: _paginatedAnimes[index],
            onTap: () => _handleAnimeSelected(_paginatedAnimes[index]),
          );
        },
      ),
    );
  }

  Widget _buildPagination() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 480;
    final isTinyScreen = screenWidth < 360;

    final showEllipsis = _totalPages > 5;
    final startPage = (_currentPage - 2).clamp(1, _totalPages);
    final endPage = (_currentPage + 2).clamp(1, _totalPages);

    final pages = <Widget>[];

    // Primer número de página
    pages.add(
      _buildPageButton(1, _currentPage == 1, isSmallScreen, isTinyScreen),
    );

    // Puntos suspensivos al inicio
    if (showEllipsis && startPage > 2) {
      pages.add(
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isTinyScreen ? 1 : (isSmallScreen ? 2 : 3)),
          child: Text(
            '...',
            style: TextStyle(
              color: AppTheme.textColor,
              fontSize: isTinyScreen ? 10 : (isSmallScreen ? 12 : 14),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    // Números de página intermedios
    for (int i = startPage; i <= endPage; i++) {
      if (i != 1 && i != _totalPages) {
        pages.add(
          _buildPageButton(i, _currentPage == i, isSmallScreen, isTinyScreen),
        );
      }
    }

    // Puntos suspensivos al final
    if (showEllipsis && endPage < _totalPages - 1) {
      pages.add(
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isTinyScreen ? 1 : (isSmallScreen ? 2 : 3)),
          child: Text(
            '...',
            style: TextStyle(
              color: AppTheme.textColor,
              fontSize: isTinyScreen ? 10 : (isSmallScreen ? 12 : 14),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    // Último número de página
    if (_totalPages > 1) {
      pages.add(
        _buildPageButton(_totalPages, _currentPage == _totalPages, isSmallScreen, isTinyScreen),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: isTinyScreen ? 1 : (isSmallScreen ? 3 : 5),
        runSpacing: 8,
        children: [
          // Botón anterior
          if (_currentPage > 1)
            ElevatedButton(
              onPressed: () {
                setState(() => _currentPage--);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.inputColor,
                side: const BorderSide(color: AppTheme.borderColor),
                padding: EdgeInsets.symmetric(
                  horizontal: isTinyScreen ? 4 : (isSmallScreen ? 8 : 12),
                  vertical: isTinyScreen ? 4 : (isSmallScreen ? 6 : 8),
                ),
              ),
              child: Text(
                '«',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontSize: isTinyScreen ? 12 : (isSmallScreen ? 14 : 16),
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          else
            ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.inputColor,
                side: const BorderSide(color: AppTheme.borderColor),
                padding: EdgeInsets.symmetric(
                  horizontal: isTinyScreen ? 4 : (isSmallScreen ? 8 : 12),
                  vertical: isTinyScreen ? 4 : (isSmallScreen ? 6 : 8),
                ),
              ),
              child: Text(
                '«',
                style: TextStyle(
                  color: AppTheme.textSecondaryColor,
                  fontSize: isTinyScreen ? 12 : (isSmallScreen ? 14 : 16),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          // Números de página
          ...pages,
          // Botón siguiente
          if (_currentPage < _totalPages)
            ElevatedButton(
              onPressed: () {
                setState(() => _currentPage++);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.inputColor,
                side: const BorderSide(color: AppTheme.borderColor),
                padding: EdgeInsets.symmetric(
                  horizontal: isTinyScreen ? 4 : (isSmallScreen ? 8 : 12),
                  vertical: isTinyScreen ? 4 : (isSmallScreen ? 6 : 8),
                ),
              ),
              child: Text(
                '»',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontSize: isTinyScreen ? 12 : (isSmallScreen ? 14 : 16),
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          else
            ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.inputColor,
                side: const BorderSide(color: AppTheme.borderColor),
                padding: EdgeInsets.symmetric(
                  horizontal: isTinyScreen ? 4 : (isSmallScreen ? 8 : 12),
                  vertical: isTinyScreen ? 4 : (isSmallScreen ? 6 : 8),
                ),
              ),
              child: Text(
                '»',
                style: TextStyle(
                  color: AppTheme.textSecondaryColor,
                  fontSize: isTinyScreen ? 12 : (isSmallScreen ? 14 : 16),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPageButton(int pageNumber, bool isActive, bool isSmallScreen, bool isTinyScreen) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isTinyScreen ? 1 : (isSmallScreen ? 2 : 3)),
      child: ElevatedButton(
        onPressed: () {
          setState(() => _currentPage = pageNumber);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isActive ? AppTheme.primaryColor : AppTheme.inputColor,
          side: const BorderSide(color: AppTheme.borderColor),
          padding: EdgeInsets.symmetric(
            horizontal: isTinyScreen ? 4 : (isSmallScreen ? 6 : 8),
            vertical: isTinyScreen ? 3 : (isSmallScreen ? 4 : 6),
          ),
        ),
        child: Text(
          pageNumber.toString(),
          style: TextStyle(
            color: AppTheme.textColor,
            fontSize: isTinyScreen ? 10 : (isSmallScreen ? 12 : 14),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}