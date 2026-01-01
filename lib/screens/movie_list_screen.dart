import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../providers/booking_provider.dart';
import '../constants/colors.dart';
import '../routes/app_routes.dart';
import '../widgets/movie_card.dart';
import '../widgets/custom_tab.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_message.dart';

enum MovieTab { nowPlaying, comingSoon, tomorrow }

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen>
    with SingleTickerProviderStateMixin {
  final MovieService _movieService = MovieService();
  
  List<Movie> _allMovies = [];
  List<Movie> _displayedMovies = [];
  bool _isLoading = true;
  String? _errorMessage;
  MovieTab _selectedTab = MovieTab.nowPlaying;
  
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _loadMovies();
  }

  void _initAnimations() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeIn,
      ),
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadMovies() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final movies = await _movieService.getPopularMovies();
      setState(() {
        _allMovies = movies;
        _filterMoviesByTab();
        _isLoading = false;
      });
      if (movies.isNotEmpty) {
        _animationController.forward();
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load movies. Please try again.';
        _isLoading = false;
      });
    }
  }

  void _filterMoviesByTab() {
    switch (_selectedTab) {
      case MovieTab.nowPlaying:
        _displayedMovies = _allMovies;
        break;
      case MovieTab.comingSoon:
      case MovieTab.tomorrow:
        // Empty for demo - would filter by release date in production
        _displayedMovies = [];
        break;
    }
  }

  void _onTabSelected(MovieTab tab) {
    setState(() {
      _selectedTab = tab;
      _filterMoviesByTab();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.textPrimary),
            )
          : _errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: ErrorMessage(
                      message: _errorMessage!,
                      onRetry: _loadMovies,
                    ),
                  ),
                    )
                  : RefreshIndicator(
                      onRefresh: _loadMovies,
                  color: AppColors.textPrimary,
                  child: CustomScrollView(
                    slivers: [
                      // Top section with date and tabs
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Date display
                              const Text(
                                '12 JUN',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  CustomTab(
                                    label: 'Now Playing',
                                    isSelected: _selectedTab == MovieTab.nowPlaying,
                                    onTap: () => _onTabSelected(MovieTab.nowPlaying),
                                  ),
                                  const SizedBox(width: 20),
                                  CustomTab(
                                    label: 'Coming Soon',
                                    isSelected: _selectedTab == MovieTab.comingSoon,
                                    onTap: () => _onTabSelected(MovieTab.comingSoon),
                                  ),
                                  const Spacer(),
                                  GestureDetector(
                                    onTap: () => _onTabSelected(MovieTab.tomorrow),
                                    child: Text(
                                      'Tomorrow >',
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_selectedTab == MovieTab.nowPlaying &&
                          _displayedMovies.isNotEmpty)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 20,
                            ),
                            child: FadeTransition(
                              opacity: _fadeAnimation,
                              child: ScaleTransition(
                                scale: _scaleAnimation,
                                child: _buildFeaturedMovie(_displayedMovies[0]),
                              ),
                            ),
                        ),
                      ),
                      if (_displayedMovies.isEmpty)
                        SliverFillRemaining(
                          child: EmptyState(
                            message: _selectedTab == MovieTab.nowPlaying
                                ? 'No movies available'
                                : 'No movies ${_selectedTab == MovieTab.comingSoon ? "coming soon" : "for tomorrow"}',
                            icon: Icons.movie_outlined,
                          ),
                        )
                      else
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                          sliver: SliverGrid(
                              gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                              childAspectRatio: 0.65,
                            ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                final movieIndex = _selectedTab == MovieTab.nowPlaying
                                    ? index + 1
                                    : index;
                                if (movieIndex >= _displayedMovies.length) {
                                  return null;
                                }
                                final movie = _displayedMovies[movieIndex];
                                return MovieCard(
                                  movie: movie,
                                  onTap: () => _navigateToMovieDetail(movie),
                                );
                              },
                              childCount: _selectedTab == MovieTab.nowPlaying
                                  ? (_displayedMovies.length > 1
                                      ? _displayedMovies.length - 1
                                      : 0)
                                  : _displayedMovies.length,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
      bottomNavigationBar: _allMovies.isNotEmpty
          ? Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.blackWithOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildNavItem(Icons.home, 'Home', isSelected: true),
                      _buildNavItem(Icons.play_circle_outline, 'Moves'),
                      _buildNavItem(Icons.notifications_outlined, ''),
                      _buildNavItem(Icons.person_outline, ''),
                    ],
                  ),
                ),
              ),
            )
          : null,
    );
  }

  void _navigateToMovieDetail(Movie movie) {
    Provider.of<BookingProvider>(context, listen: false)
        .setSelectedMovie(movie);
    Navigator.pushNamed(
      context,
      AppRoutes.movieDetail,
      arguments: movie,
    );
  }

  Widget _buildFeaturedMovie(Movie movie) {
    return GestureDetector(
      onTap: () => _navigateToMovieDetail(movie),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Hero(
                  tag: 'movie_${movie.id}',
                  child: SizedBox(
                    height: 400,
                    width: double.infinity,
                    child: CachedNetworkImage(
                      imageUrl: MovieService.getImageUrl(movie.posterPath),
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: AppColors.seatBooked,
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: AppColors.seatBooked,
                        child: const Icon(
                          Icons.error,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
                // Overlay with movie info
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.blackWithOpacity(0.8),
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (movie.genres.isNotEmpty)
                          Text(
                            movie.genres.take(3).join(', ').toUpperCase(),
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              '${movie.duration}m',
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (movie.genres.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.whiteWithOpacity(0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  movie.genres.first,
                                  style: const TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            movie.title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, {bool isSelected = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isSelected ? AppColors.textPrimary : AppColors.textTertiary,
          size: 24,
        ),
        if (label.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? AppColors.textPrimary : AppColors.textTertiary,
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }
}
