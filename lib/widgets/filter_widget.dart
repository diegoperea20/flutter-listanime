import 'package:flutter/material.dart';
import '../models/anime.dart';
import '../theme/app_theme.dart';

class FilterWidget extends StatefulWidget {
  final List<Anime> allAnimes;
  final Function(List<Anime>) onFilterChanged;

  const FilterWidget({
    Key? key,
    required this.allAnimes,
    required this.onFilterChanged,
  }) : super(key: key);

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  late List<String> _allCategories;
  List<String> _selectedCategories = [];
  double _minValue = 0;
  double _maxValue = 10;
  String? _sortOrder;
  String? _selectedStatus;
  String _searchName = '';

  @override
  void initState() {
    super.initState();
    _allCategories = _extractCategories();
  }

  List<String> _extractCategories() {
    final Set<String> categories = {};
    for (var anime in widget.allAnimes) {
      categories.addAll(anime.category);
    }
    return categories.toList()..sort();
  }

  void _applyFilters() {
    List<Anime> filtered = widget.allAnimes.where((anime) {
      final categoryMatch = _selectedCategories.isEmpty ||
          anime.category.any((c) => _selectedCategories.contains(c));
      final valueMatch =
          anime.value >= _minValue && anime.value <= _maxValue;
      final statusMatch =
          _selectedStatus == null || anime.status == _selectedStatus;
      final nameMatch =
          anime.name.toLowerCase().contains(_searchName.toLowerCase());

      return categoryMatch && valueMatch && statusMatch && nameMatch;
    }).toList();

    // Apply sorting
    if (_sortOrder != null) {
      switch (_sortOrder) {
        case 'asc':
          filtered.sort((a, b) => a.name.compareTo(b.name));
          break;
        case 'desc':
          filtered.sort((a, b) => b.name.compareTo(a.name));
          break;
        case 'value-asc':
          filtered.sort((a, b) => a.value.compareTo(b.value));
          break;
        case 'value-desc':
          filtered.sort((a, b) => b.value.compareTo(a.value));
          break;
      }
    }

    widget.onFilterChanged(filtered);
  }

  void _resetFilters() {
    setState(() {
      _selectedCategories = [];
      _minValue = 0;
      _maxValue = 10;
      _sortOrder = null;
      _selectedStatus = null;
      _searchName = '';
    });
    _applyFilters();
  }

  void _showCategoryDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setStateDialog) {
            return AlertDialog(
              title: const Text(
                'Seleccionar Categorías',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: AppTheme.cardColor,
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: _allCategories.map((String category) {
                    return Theme(
                      data: Theme.of(context).copyWith(
                        unselectedWidgetColor: AppTheme.borderColor,
                      ),
                      child: CheckboxListTile(
                        title: Text(
                          category,
                          style: const TextStyle(
                            color: AppTheme.textColor,
                            fontSize: 14,
                          ),
                        ),
                        value: _selectedCategories.contains(category),
                        onChanged: (bool? value) {
                          setStateDialog(() {
                            if (value == true) {
                              _selectedCategories.add(category);
                            } else {
                              _selectedCategories.remove(category);
                            }
                          });
                        },
                        activeColor: Colors.blue,
                        checkColor: Colors.white,
                      ),
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _applyFilters();
                  },
                  child: const Text(
                    'Aceptar',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;

    if (isSmallScreen) {
      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildCategoryButton(),
              const SizedBox(height: 12),
              _buildValueFilter(),
              const SizedBox(height: 12),
              _buildSortDropdown(),
              const SizedBox(height: 12),
              _buildStatusDropdown(),
              const SizedBox(height: 12),
              _buildSearchField(),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _resetFilters,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.inputColor,
                  side: const BorderSide(color: AppTheme.borderColor),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                ),
                child: const Text(
                  'Limpiar',
                  style: TextStyle(
                    color: AppTheme.textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            _buildCategoryButton(),
            _buildValueFilter(),
            _buildSortDropdown(),
            _buildStatusDropdown(),
            _buildSearchField(),
            ElevatedButton(
              onPressed: _resetFilters,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.inputColor,
                side: const BorderSide(color: AppTheme.borderColor),
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              ),
              child: const Text(
                'Limpiar',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.inputColor,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _showCategoryDialog,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _selectedCategories.isEmpty
                    ? 'Categorías'
                    : 'Categorías (${_selectedCategories.length})',
                style: const TextStyle(
                  color: AppTheme.textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_drop_down,
                color: AppTheme.textColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildValueFilter() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;

    return Container(
      width: isSmallScreen ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.inputColor,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Valor⭐',
            style: TextStyle(
              color: AppTheme.textColor,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Min',
                      style: TextStyle(
                        color: AppTheme.textSecondaryColor,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 4),
                      ),
                      style: const TextStyle(
                        color: AppTheme.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      controller:
                          TextEditingController(text: _minValue.toString()),
                      onChanged: (value) {
                        final parsed = double.tryParse(value);
                        if (parsed != null && parsed >= 0 && parsed <= 10) {
                          setState(() => _minValue = parsed);
                          _applyFilters();
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Max',
                      style: TextStyle(
                        color: AppTheme.textSecondaryColor,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 4),
                      ),
                      style: const TextStyle(
                        color: AppTheme.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      controller:
                          TextEditingController(text: _maxValue.toString()),
                      onChanged: (value) {
                        final parsed = double.tryParse(value);
                        if (parsed != null && parsed >= 0 && parsed <= 10) {
                          setState(() => _maxValue = parsed);
                          _applyFilters();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSortDropdown() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;

    return Container(
      width: isSmallScreen ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppTheme.inputColor,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButton<String?>(
        value: _sortOrder,
        underline: const SizedBox(),
        style: const TextStyle(color: AppTheme.textColor),
        dropdownColor: AppTheme.cardColor,
        isExpanded: isSmallScreen,
        items: [
          const DropdownMenuItem<String?>(
            value: null,
            child: Text('Seleccionar Orden'),
          ),
          const DropdownMenuItem<String>(
            value: 'asc',
            child: Text('A-Z'),
          ),
          const DropdownMenuItem<String>(
            value: 'desc',
            child: Text('Z-A'),
          ),
          const DropdownMenuItem<String>(
            value: 'value-asc',
            child: Text('Valor⭐Ascendente'),
          ),
          const DropdownMenuItem<String>(
            value: 'value-desc',
            child: Text('Valor⭐Descendente'),
          ),
        ],
        onChanged: (value) {
          setState(() => _sortOrder = value);
          _applyFilters();
        },
      ),
    );
  }

  Widget _buildStatusDropdown() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;

    return Container(
      width: isSmallScreen ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppTheme.inputColor,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButton<String?>(
        value: _selectedStatus,
        underline: const SizedBox(),
        style: const TextStyle(color: AppTheme.textColor),
        dropdownColor: AppTheme.cardColor,
        isExpanded: isSmallScreen,
        items: [
          const DropdownMenuItem<String?>(
            value: null,
            child: Text('Seleccionar Estado'),
          ),
          const DropdownMenuItem<String>(
            value: 'Finalizado',
            child: Text('Finalizado'),
          ),
          const DropdownMenuItem<String>(
            value: 'Activo',
            child: Text('Activo'),
          ),
        ],
        onChanged: (value) {
          setState(() => _selectedStatus = value);
          _applyFilters();
        },
      ),
    );
  }

  Widget _buildSearchField() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;

    return Container(
      width: isSmallScreen ? double.infinity : 200,
      decoration: BoxDecoration(
        color: AppTheme.inputColor,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        decoration: const InputDecoration(
          hintText: 'Buscar por nombre',
          hintStyle: TextStyle(color: AppTheme.textSecondaryColor),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          suffixIcon: Icon(Icons.search, color: AppTheme.textSecondaryColor),
        ),
        style: const TextStyle(color: AppTheme.textColor),
        onChanged: (value) {
          setState(() => _searchName = value);
          _applyFilters();
        },
      ),
    );
  }
}