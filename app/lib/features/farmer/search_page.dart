import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/app_data.dart';
import '../../data/models/enums.dart';
import '../../data/providers.dart';
import '../../data/services/ranking_service.dart';
import '../../shared/ui/common.dart';
import 'result_card.dart';

/// Farmer search: operation, date strip, filters, ranked results.
class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  ServiceCategory _operation = ServiceCategory.ploughing;
  DateTime _date = _today();
  SearchFilters _filters = const SearchFilters();

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  void initState() {
    super.initState();
    _date = _today();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);
    final farm = data.primaryFarm;

    final days = List.generate(14, (i) => _today().add(Duration(days: i)));

    final results = (farm == null)
        ? const <RankedResult>[]
        : data.search(
            operation: _operation,
            farm: farm,
            date: _date,
            filters: _filters,
          );

    return Scaffold(
      appBar: AppBar(
        title: Text(l.navSearch),
        actions: [
          TextButton(
            onPressed: () => _showFilters(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.tune_rounded, size: 18),
                const SizedBox(width: 4),
                Text(l.filterTitle),
              ],
            ),
          ),
        ],
      ),
      body: farm == null
          ? EmptyState(
              icon: Icons.map_rounded,
              title: l.bookingNoFarm,
              message: l.farmAdd,
              actionLabel: l.bookingAddFarm,
              onAction: () => _openFarmEditor(context),
            )
          : Column(
              children: [
                _OperationSelector(
                  selected: _operation,
                  onChanged: (c) => setState(() => _operation = c),
                ),
                _DateStrip(
                  days: days,
                  selected: _date,
                  onPicked: (d) => setState(() {
                    _date = d;
                  }),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      l.resultsCount(
                        results.length,
                        categoryName(l, _operation),
                        farm.village,
                      ),
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                ),
                Expanded(
                  child: results.isEmpty
                      ? EmptyState(
                          icon: Icons.search_off_rounded,
                          title: l.searchNoResults,
                          message: l.homePilotNote,
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                          itemCount: results.length,
                          itemBuilder: (context, i) {
                            final r = results[i];
                            return ResultCard(
                              result: r,
                              rank: i + 1,
                              onTap: () => context.go(
                                P.withId(P.listingDetail, r.listing.id),
                              ),
                            )
                                .animate(delay: 30.ms * i.clamp(0, 8))
                                .fadeIn(duration: 180.ms);
                          },
                        ),
                ),
              ],
            ),
    );
  }

  void _showFilters(BuildContext context) {
    showModalBottomSheet<SearchFilters>(
      context: context,
      builder: (_) => _FilterSheet(
        filters: _filters,
        applied: (f) => setState(() => _filters = f),
      ),
    );
  }

  void _openFarmEditor(BuildContext context) {
    // Farm editor lands with the profile task; for now direct to profile.
    GoRouter.of(context).go(P.profile);
  }
}

/// Horizontal operation chips.
class _OperationSelector extends StatelessWidget {
  const _OperationSelector({required this.selected, required this.onChanged});

  final ServiceCategory selected;
  final ValueChanged<ServiceCategory> onChanged;

  static const _list = <ServiceCategory>[
    ServiceCategory.ploughing,
    ServiceCategory.tillage,
    ServiceCategory.harvesting,
    ServiceCategory.spraying,
    ServiceCategory.transport,
    ServiceCategory.sowing,
    ServiceCategory.labour,
    ServiceCategory.irrigation,
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _list.length,
        separatorBuilder: (_, i) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final c = _list[i];
          final isSel = c == selected;
          return Padding(
            padding: EdgeInsets.only(top: i == 0 ? 2 : 0),
            child: FilterChip(
              label: Text(categoryName(l, c)),
              selected: isSel,
              showCheckmark: false,
              onSelected: (_) => onChanged(c),
              labelPadding: const EdgeInsets.symmetric(horizontal: 10),
            ),
          );
        },
      ),
    );
  }
}

/// Next 14 days selector.
class _DateStrip extends StatelessWidget {
  const _DateStrip({
    required this.days,
    required this.selected,
    required this.onPicked,
  });

  final List<DateTime> days;
  final DateTime selected;
  final ValueChanged<DateTime> onPicked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 62,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        itemCount: days.length,
        separatorBuilder: (_, i) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final d = days[i];
          final isSel = _sameDay(d, selected);
          final weekday = Fmt.weekdayShort(d);
          return GestureDetector(
            onTap: () => onPicked(d),
            child: Container(
              width: 56,
              decoration: ShapeDecoration(
                color: isSel
                    ? theme.colorScheme.primary
                    : theme.colorScheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                    color: isSel
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outline,
                  ),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    weekday,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isSel
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${d.day}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: isSel
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    Fmt.monthShort(d),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isSel
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

/// Filter sheet: type, max price, max distance, min rating, sort.
class _FilterSheet extends ConsumerStatefulWidget {
  const _FilterSheet({required this.filters, required this.applied});

  final SearchFilters filters;
  final ValueChanged<SearchFilters> applied;

  @override
  ConsumerState<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends ConsumerState<_FilterSheet> {
  late double? _maxPrice = widget.filters.maxPricePerUnit;
  late double? _maxDistance = widget.filters.maxDistanceKm;
  late double? _minRating = widget.filters.minRating;
  late SearchSort _sort = widget.filters.sort;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.filterTitle, style: theme.textTheme.titleLarge),
            const SizedBox(height: 14),
            Text(l.filterMaxPrice, style: theme.textTheme.titleSmall),
            Slider(
              value: _maxPrice ?? 3000,
              min: 200,
              max: 3000,
              divisions: 28,
              label: _maxPrice == null
                  ? l.filterAny
                  : Fmt.inr(_maxPrice!),
              onChanged: (v) => setState(() => _maxPrice = v),
            ),
            Row(
              children: [
                Switch(
                  value: _maxPrice == null,
                  onChanged: (noLimit) =>
                      setState(() => _maxPrice = noLimit ? null : 1500),
                ),
                Text(l.filterAny),
              ],
            ),
            const SizedBox(height: 6),
            Text(l.filterMaxDistance, style: theme.textTheme.titleSmall),
            Slider(
              value: _maxDistance ?? 30,
              min: 2,
              max: 30,
              divisions: 14,
              label: _maxDistance == null
                  ? l.filterAny
                  : '${_maxDistance!.round()} km',
              onChanged: (v) => setState(() => _maxDistance = v),
            ),
            Row(
              children: [
                Switch(
                  value: _maxDistance == null,
                  onChanged: (any) =>
                      setState(() => _maxDistance = any ? null : 10),
                ),
                Text(l.filterAny),
              ],
            ),
            const SizedBox(height: 6),
            Text(l.filterMinRating, style: theme.textTheme.titleSmall),
            const SizedBox(height: 6),
            SegmentedButton<double>(
              segments: [
                ButtonSegment(value: 0, label: Text(l.filterAny)),
                const ButtonSegment(value: 3, label: Text('3+')),
                const ButtonSegment(value: 4, label: Text('4+')),
                const ButtonSegment(value: 4.5, label: Text('4.5+')),
              ],
              selected: {_minRating ?? 0},
              onSelectionChanged: (s) =>
                  setState(() => _minRating = s.first == 0 ? null : s.first),
            ),
            const SizedBox(height: 12),
            Text(l.sortRecommended.split(' ')[0], style: theme.textTheme.titleSmall),
            const SizedBox(height: 6),
            SegmentedButton<SearchSort>(
              segments: [
                ButtonSegment(
                  value: SearchSort.recommended,
                  label: Text(l.sortRecommended),
                ),
                ButtonSegment(
                  value: SearchSort.cheapest,
                  label: Text(l.sortCheapest),
                ),
                ButtonSegment(
                  value: SearchSort.nearest,
                  label: Text(l.sortNearest),
                ),
              ],
              selected: {_sort},
              onSelectionChanged: (s) => setState(() => _sort = s.first),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _maxPrice = null;
                        _maxDistance = null;
                        _minRating = null;
                        _sort = SearchSort.recommended;
                      });
                    },
                    child: Text(l.filterReset),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      widget.applied(
                        SearchFilters(
                          maxPricePerUnit: _maxPrice,
                          maxDistanceKm: _maxDistance,
                          minRating: _minRating,
                          sort: _sort,
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                    child: Text(l.filterApply),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

