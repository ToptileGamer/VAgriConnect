import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/models/enums.dart';
import '../../data/models/listing.dart';
import '../../data/providers.dart';

/// Create or edit a listing (PRD FR-L1): type, category, rate, travel
/// charge, service radius, operator and fuel inclusion, worker count for
/// labour teams, and the tap-to-block availability strip (FR-L2).
class ListingFormPage extends ConsumerStatefulWidget {
  const ListingFormPage({super.key, this.listingId});

  final String? listingId;

  @override
  ConsumerState<ListingFormPage> createState() => _ListingFormPageState();
}

class _ListingFormPageState extends ConsumerState<ListingFormPage> {
  final _title = TextEditingController();
  final _rate = TextEditingController();
  final _travel = TextEditingController();
  final _radius = TextEditingController();
  final _detail = TextEditingController();

  ListingType _type = ListingType.machinery;
  ServiceCategory _category = ServiceCategory.ploughing;
  RateUnit _unit = RateUnit.hour;
  bool _operator = true;
  bool _fuel = true;
  int _workers = 4;
  bool _busy = false;
  Listing? _existing;

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  void initState() {
    super.initState();
    final data = ref.read(appDataProvider);
    final id = widget.listingId;
    _existing = id == null ? null : data.listingById(id);
    final e = _existing;
    if (e != null) {
      _type = e.type;
      _category = e.category;
      _unit = e.rateUnit;
      _operator = e.operatorIncluded;
      _fuel = e.fuelIncluded;
      _workers = e.workerCount <= 0 ? 4 : e.workerCount;
      _title.text = e.title;
      _rate.text = _numText(e.rate);
      _travel.text = _numText(e.travelRatePerKm);
      _radius.text = '${e.serviceRadiusKm}';
      _detail.text = e.modelOrSkills ?? '';
    }
  }

  String _numText(double v) =>
      v == v.roundToDouble() ? '${v.round()}' : v.toString();

  @override
  void dispose() {
    _title.dispose();
    _rate.dispose();
    _travel.dispose();
    _radius.dispose();
    _detail.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);

    final isEdit = _existing != null;
    final days = List.generate(14, (i) => _today().add(Duration(days: i)));

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? l.listingEdit : l.listingCreate),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // --------------------------------------------------------- type
          Text(l.listingType, style: theme.textTheme.titleSmall),
          const SizedBox(height: 6),
          SegmentedButton<ListingType>(
            segments: [
              for (final t in ListingType.values)
                ButtonSegment(
                  value: t,
                  icon: Icon(
                    t == ListingType.machinery
                        ? Icons.agriculture_rounded
                        : Icons.groups_rounded,
                  ),
                  label: Text(listingTypeName(l, t)),
                ),
            ],
            selected: {_type},
            onSelectionChanged: (s) => setState(() {
              _type = s.first;
              if (_type == ListingType.labour && _unit == RateUnit.hour) {
                // Labour teams quote per day by default.
                _unit = RateUnit.day;
              }
              if (_type == ListingType.labour) {
                _operator = true;
                _fuel = true;
              }
            }),
          ),
          const SizedBox(height: 14),

          // ----------------------------------------------------- category
          DropdownButtonFormField<ServiceCategory>(
            initialValue: _category,
            decoration: InputDecoration(
              labelText: l.listingCategory,
              prefixIcon: const Icon(Icons.category_rounded),
            ),
            items: [
              for (final c in ServiceCategory.values)
                DropdownMenuItem(value: c, child: Text(categoryName(l, c))),
            ],
            onChanged: (c) => setState(() => _category = c ?? _category),
          ),
          const SizedBox(height: 14),

          // -------------------------------------------------------- title
          TextField(
            controller: _title,
            maxLength: 60,
            decoration: InputDecoration(
              labelText: l.listingTitle,
              hintText: l.listingTitleHint,
              counterText: '',
            ),
          ),
          const SizedBox(height: 14),

          // -------------------------------------------------- rate + unit
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: _rate,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l.listingRate,
                    prefixText: '\u20B9 ',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: DropdownButtonFormField<RateUnit>(
                  initialValue: _unit,
                  decoration: InputDecoration(labelText: l.listingRateUnit),
                  items: [
                    for (final u in RateUnit.values)
                      DropdownMenuItem(
                        value: u,
                        child: Text(rateUnitName(l, u)),
                      ),
                  ],
                  onChanged: (u) => setState(() => _unit = u ?? _unit),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // --------------------------------------- travel charge + radius
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _travel,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l.listingTravelPerKm,
                    prefixText: '\u20B9 ',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _radius,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l.listingServiceRadius,
                    suffixText: 'km',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // -------------------------------------------- operator and fuel
          if (_type == ListingType.machinery) ...[
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.listingOperator),
              value: _operator,
              onChanged: (v) => setState(() => _operator = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.listingFuel),
              value: _fuel,
              onChanged: (v) => setState(() => _fuel = v),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _detail,
              maxLength: 60,
              decoration: InputDecoration(
                labelText: l.detailModel,
                hintText: 'For example: 2019 model, rotavator and plough set',
                counterText: '',
              ),
            ),
            const SizedBox(height: 6),
          ],

          // ------------------------------------------------------- labour
          if (_type == ListingType.labour) ...[
            const SizedBox(height: 6),
            Text(
              '${l.listingWorkersCount}: $_workers',
              style: theme.textTheme.titleSmall,
            ),
            Slider(
              value: _workers.toDouble(),
              min: 1,
              max: 20,
              divisions: 19,
              label: '$_workers',
              onChanged: (v) => setState(() => _workers = v.round()),
            ),
            TextField(
              controller: _detail,
              maxLength: 60,
              decoration: InputDecoration(
                labelText: l.listingSkill,
                hintText: l.listingSkillHint,
                counterText: '',
              ),
            ),
          ],

          // ------------------------------------------------- availability
          if (isEdit) ...[
            const SizedBox(height: 18),
            Text(l.listingAvailability, style: theme.textTheme.titleSmall),
            const SizedBox(height: 6),
            SizedBox(
              height: 62,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: days.length,
                separatorBuilder: (_, i) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final d = days[i];
                  final blocked = data.isBlocked(_existing!.id, d);
                  return GestureDetector(
                    onTap: () => data.toggleBlock(_existing!, d),
                    child: Container(
                      width: 56,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: ShapeDecoration(
                        color: blocked
                            ? theme.colorScheme.errorContainer
                            : theme.colorScheme.surface,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppTheme.controlRadius),
                          side: BorderSide(
                            color: blocked
                                ? theme.colorScheme.error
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
                              color: blocked
                                  ? theme.colorScheme.error
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            '${d.day}',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: blocked
                                  ? theme.colorScheme.error
                                  : theme.colorScheme.onSurface,
                            ),
                          ),
                          Text(
                            Fmt.monthShort(d),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: blocked
                                  ? theme.colorScheme.error
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l.availabilityNote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _busy ? null : () => _save(l),
              child: Text(l.listingSave),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _save(AppLocalizations l) async {
    final title = _title.text.trim();
    final rate = double.tryParse(_rate.text.trim()) ?? 0;
    final travel = double.tryParse(_travel.text.trim()) ?? 0;
    final radius = int.tryParse(_radius.text.trim()) ?? 0;
    final detail = _detail.text.trim();

    if (title.isEmpty || rate <= 0 || radius <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.errGeneric),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _busy = true);
    final data = ref.read(appDataProvider);
    await data.saveListing(
      existing: _existing,
      type: _type,
      category: _category,
      title: title,
      rate: rate,
      rateUnit: _unit,
      travelPerKm: travel,
      serviceRadiusKm: radius,
      operatorIncluded: _type == ListingType.machinery ? _operator : true,
      fuelIncluded: _type == ListingType.machinery ? _fuel : true,
      workerCount: _type == ListingType.labour ? _workers : 0,
      model: _type == ListingType.machinery && detail.isNotEmpty ? detail : null,
      skills: _type == ListingType.labour && detail.isNotEmpty ? detail : null,
      isActive: _existing?.isActive ?? true,
    );
    if (!mounted) return;
    Navigator.of(context).pop();
  }
}
