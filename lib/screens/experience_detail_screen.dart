import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  static String _formatDate(DateTime? date) {
    if (date == null) return '-';
    final local = date.toLocal();
    final month = local.month.toString().padLeft(2, '0');
    final day = local.day.toString().padLeft(2, '0');
    return '${local.year}-$month-$day';
  }

  static String _orDash(String value) => value.isEmpty ? '-' : value;

  @override
  Widget build(BuildContext context) {
    final imageUrl = experience.experienceImageUrl.isNotEmpty
        ? experience.experienceImageUrl
        : experience.thumbnail;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Experience Detail'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imageUrl.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox.shrink(),
                  ),
                ),
              ),
            Text(
              experience.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _DetailRow(label: 'Category', value: experience.categoryLabel),
            _DetailRow(label: 'Description', value: experience.description),
            _DetailRow(
              label: 'Started at',
              value: _formatDate(experience.startedAt),
            ),
            _DetailRow(
              label: 'Ended at',
              value: experience.isOngoing
                  ? 'Ongoing'
                  : _formatDate(experience.endedAt),
            ),
            _DetailRow(label: 'Thumbnail', value: _orDash(experience.thumbnail)),
            _DetailRow(
              label: 'Image URL',
              value: _orDash(experience.experienceImageUrl),
            ),
            _DetailRow(label: 'Stars', value: '${experience.starCount}'),
            _DetailRow(
              label: 'Starred by',
              value: _orDash(experience.starredByNames),
            ),
            _DetailRow(label: 'ID', value: experience.id ?? '-'),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
          const SizedBox(height: 2),
          Text(value),
        ],
      ),
    );
  }
}
