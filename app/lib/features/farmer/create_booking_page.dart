import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/models/entities.dart';
import '../../data/models/enums.dart';
import '../../data/models/listing.dart';
import '../../data/providers.dart';
import '../../data/services/weather_service.dart';
import '../../shared/ui/common.dart';

/// Job details before payment (PRD FR-B1, FR-B2): farm, date, start time,
/// quantity and, for labour, the requested worker count. A weather card
/// advises against unsuitable dates using the pilot rule set.
class CreateBookingPage extends ConsumerStatefulWidget {
  const CreateBookingPage({super.key, required this.listingId});

  final String listingId;

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  ConsumerState<CreateBookingPage> createState() => _CreateBookingPageState();
}

class _CreateBookingPageState extends ConsumerState<CreateBookingPage> {
  WeatherReport? _report;
  WeatherService? _weather;
  bool _weatherLoading = true;

  DateTime _date = CreateBookingPage._today();
  late ServiceCategory _operation;
  int _startTime = 9 * 60;
  double _quantity = 1;
  int _workers = 1;
  String _farmId = '';

  @override
  void initState() {
    super.initState();
    final data = ref.read(appDataProvider);
    final listing = data.listingById(widget.listingId);
    _operation = listing?.category ?? ServiceCategory.ploughing;
    final farm = data.primaryFarm;
    _farmId = farm?.id ?? '';
    _quantity = listing == null
        ? 1
        : switch (listing.rateUnit) {
            RateUnit.acre => farm?.acreage ?? 1,
            RateUnit.day => 1,
            RateUnit.hour => 4,
          };
    _workers = listing == null || listing.workerCount == 0
        ? 1
        : listing.workerCount;
    unawaited(_loadWeather());
  }

  Future<void> _loadWeather() async {
    final farm = ref.read(appDataProvider).primaryFarm;
    if (farm == null) {
      if (mounted) setState(() => _weatherLoading = false);
      return;
    }
    final weather = ref.read(weatherServiceProvider);
    final report = await weather.forecast(farm.lat, farm.lng);
    if (!mounted) return;
    setState(() {
      _weather = weather;
      _report = report;
      _weatherLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);

    final listing = data.listingById(widget.listingId);
    if (listing == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.inventory_2_outlined,
          title: 'Listing not found',
          message: 'The listing is no longer active.',
        ),
      );
    }
    if (data.farms.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l.jobDetails)),
        body: EmptyState(
          icon: Icons.map_rounded,
          title: l.bookingNoFarm,
          message: l.homePilotNote,
          actionLabel: l.bookingAddFarm,
          onAction: () => context.go(P.profile),
        ),
      );
    }

    // Operations this listing can serve.
    final operations = <ServiceCategory>[
      ...{listing.category, ...?listing.categories},
    ];

    final farm = data.farms.firstWhere(
      (f) => f.id == _farmId,
      orElse: () => data.farms.first,
    );

    final dateBlocked = data.isBlocked(listing.id, _date);

    return Scaffold(
      appBar: AppBar(title: Text(l.jobDetails)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          if (data.farms.length > 1) ...[
            DropdownButtonFormField<String>(
              initialValue: farm.id,
              decoration: InputDecoration(
                labelText: l.bookingSelectFarm,
                prefixIcon: const Icon(Icons.map_rounded),
              ),
              items: [
                for (final f in data.farms)
                  DropdownMenuItem(
                    value: f.id,
                    child: Text('${f.name}, ${f.village}'),
                  ),
              ],
              onChanged: (id) => setState(() => _farmId = id ?? _farmId),
            ),
            const SizedBox(height: 14),
          ] else
            KeyValueRow(
              label: l.bookingFarm,
              value: '${farm.name}, ${farm.village}',
            ),

          if (operations.length > 1) ...[
            const SizedBox(height: 6),
            Text(l.bookingOperation, style: theme.textTheme.titleSmall),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final op in operations)
                  FilterChip(
                    label: Text(categoryName(l, op)),
                    selected: op == _operation,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _operation = op),
                  ),
              ],
            ),
            const SizedBox(height: 18),
          ],

          // ------------------------------------------------------- date
          Text(l.bookingDate, style: theme.textTheme.titleSmall),
          const SizedBox(height: 6),
          _DateStrip(
            days: List.generate(
              14,
              (i) => CreateBookingPage._today().add(Duration(days: i)),
            ),
            selected: _date,
            isBlocked: (d) => data.isBlocked(listing.id, d),
            onPicked: (d) => setState(() => _date = d),
          ),
          const SizedBox(height: 18),

          // -------------------------------------------------- start time
          Text(l.bookingStartTime, style: theme.textTheme.titleSmall),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (var h = 6; h <= 17; h++)
                ChoiceChip(
                  label: Text(Fmt.timeOfDay(h * 60)),
                  selected: h * 60 == _startTime,
                  onSelected: (_) => setState(() => _startTime = h * 60),
                ),
            ],
          ),
          const SizedBox(height: 18),

          // --------------------------------------------------- quantity
          _QuantityInput(
            listing: listing,
            quantity: _quantity,
            workers: _workers,
            onQuantity: (double v) => setState(() => _quantity = v),
            onWorkers: (int v) => setState(() => _workers = v),
          ),
          const SizedBox(height: 20),

          // ---------------------------------------------------- weather
          _WeatherCard(
            weather: _weather,
            report: _report,
            loading: _weatherLoading,
            date: _date,
            operation: _operation,
            onPickDate: (DateTime d) => setState(() => _date = d),
          ),
          const SizedBox(height: 22),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (dateBlocked)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InfoBanner(
                    icon: Icons.event_busy_rounded,
                    text: l.listingUnavailableDate,
                    tone: InfoTone.danger,
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: dateBlocked ? null : () => _continue(listing, farm),
                  child: Text(l.bookingContinue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _continue(Listing listing, Farm farm) async {
    final data = ref.read(appDataProvider);
    final booking = await data.createBooking(
      listing: listing,
      farm: farm,
      operation: _operation,
      date: _date,
      startTime: _startTime,
      quantity: _quantity,
      quantityUnit: listing.rateUnit,
      workerCount: listing.type == ListingType.labour ? _workers : 0,
    );
    if (!mounted) return;
    if (booking == null) {
      final l = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.errGeneric),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    context.pushReplacement(P.withId(P.payment, booking.id));
  }
}

class _DateStrip extends StatelessWidget {
  const _DateStrip({
    required this.days,
    required this.selected,
    required this.isBlocked,
    required this.onPicked,
  });

  final List<DateTime> days;
  final DateTime selected;
  final bool Function(DateTime) isBlocked;
  final ValueChanged<DateTime> onPicked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 62,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, i) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final d = days[i];
          final isSel = _sameDay(d, selected);
          final blocked = isBlocked(d);
          return GestureDetector(
            onTap: blocked ? null : () => onPicked(d),
            child: Container(
              width: 56,
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: ShapeDecoration(
                color: isSel
                    ? theme.colorScheme.primary
                    : blocked
                        ? theme.colorScheme.surfaceContainerHighest
                        : theme.colorScheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.controlRadius),
                  side: BorderSide(
                    color: isSel
                        ? theme.colorScheme.primary
                        : blocked
                            ? theme.colorScheme.outlineVariant
                            : theme.colorScheme.outline,
                  ),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    Fmt.weekdayShort(d),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isSel
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    '${d.day}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: isSel
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurface,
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

/// Quantity editor matched to the rate unit, plus the worker count slider
/// for labour teams.
class _QuantityInput extends StatelessWidget {
  const _QuantityInput({
    required this.listing,
    required this.quantity,
    required this.workers,
    required this.onQuantity,
    required this.onWorkers,
  });

  final Listing listing;
  final double quantity;
  final int workers;
  final ValueChanged<double> onQuantity;
  final ValueChanged<int> onWorkers;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    if (listing.type == ListingType.labour) {
      final maxWorkers = listing.workerCount <= 0 ? 1 : listing.workerCount;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l.bookingWorkersNeeded}: $workers',
            style: theme.textTheme.titleSmall,
          ),
          Slider(
            value: workers.toDouble().clamp(1, maxWorkers.toDouble()),
            min: 1,
            max: maxWorkers.toDouble(),
            divisions: maxWorkers <= 1 ? 1 : maxWorkers - 1,
            label: '$workers',
            onChanged: (double v) => onWorkers(v.round().clamp(1, maxWorkers)),
          ),
          Text(
            l.bookingWorkersNeeded,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      );
    }

    final unitLabel = switch (listing.rateUnit) {
      RateUnit.acre => l.farmAcreageSuffix,
      RateUnit.hour => l.bookingHours,
      RateUnit.day => l.bookingDays,
    };
    final max = switch (listing.rateUnit) {
      RateUnit.acre => 30.0,
      RateUnit.hour => 12.0,
      RateUnit.day => 5.0,
    };
    final min = switch (listing.rateUnit) {
      RateUnit.acre => 0.5,
      RateUnit.hour => 1.0,
      RateUnit.day => 1.0,
    };
    final shown = listing.rateUnit == RateUnit.acre
        ? Fmt.km(quantity)
        : quantity.round().toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${l.bookingAcreage} ($unitLabel): $shown',
          style: theme.textTheme.titleSmall,
        ),
        Slider(
          value: quantity.clamp(min, max),
          min: min,
          max: max,
          divisions: (max - min) <= 1
              ? ((max - min) * 2).round()
              : (max - min).round(),
          label: shown,
          onChanged: (double v) => onQuantity(v),
        ),
      ],
    );
  }
}

/// Weather advice card (PRD 6.5C): status line, fact chips, alternative
/// dates with fewer warnings, and a note that advice is not binding.
class _WeatherCard extends StatelessWidget {
  const _WeatherCard({
    required this.weather,
    required this.report,
    required this.loading,
    required this.date,
    required this.operation,
    required this.onPickDate,
  });

  final WeatherService? weather;
  final WeatherReport? report;
  final bool loading;
  final DateTime date;
  final ServiceCategory operation;
  final ValueChanged<DateTime> onPickDate;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    if (loading) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              SizedBox(width: 12),
              Text('Checking forecast...'),
            ],
          ),
        ),
      );
    }

    final report = this.report;
    final weather = this.weather;
    if (report == null || weather == null) {
      return InfoBanner(
        icon: Icons.cloud_off_rounded,
        text: l.weatherUnavailable,
      );
    }
    final forecast = report.forDate(date);
    if (forecast == null) {
      return InfoBanner(
        icon: Icons.cloud_off_rounded,
        text: l.weatherUnavailable,
      );
    }

    final warnings = weather.warningsFor(operation, forecast);
    final isOk = warnings.isEmpty;
    final facts = <String>[
      l.weatherRain(forecast.rainProbability),
      l.weatherRainMm(Fmt.km(forecast.precipitationMm)),
      l.weatherWind(Fmt.km(forecast.windKmh)),
    ];
    final alternatives = weather
        .suggestAlternatives(operation, report, date)
        .toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isOk ? Icons.wb_sunny_rounded : Icons.water_drop_rounded,
                  size: 20,
                  color: isOk
                      ? theme.colorScheme.primary
                      : theme.colorScheme.error,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.weatherTitle(Fmt.dateFull(date)),
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                if (forecast.isSample || !report.isLive)
                  Text(
                    l.errOfflineWeather,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              isOk
                  ? l.weatherOk(categoryName(l, operation))
                  : l.weatherWarn(categoryName(l, operation)),
              style: theme.textTheme.bodyMedium?.copyWith(
                color:
                    isOk ? theme.colorScheme.onSurface : theme.colorScheme.error,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                for (final f in facts)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: ShapeDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: Text(f, style: theme.textTheme.labelSmall),
                  ),
              ],
            ),
            if (!isOk && alternatives.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(l.weatherAltDates, style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  for (final alt in alternatives.take(4))
                    ActionChip(
                      label: Text(Fmt.dateShort(alt)),
                      onPressed: () => onPickDate(alt),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 10),
            Text(
              l.weatherAdviceNote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
