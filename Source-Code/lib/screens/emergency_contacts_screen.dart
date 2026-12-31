import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../services/emergency_contacts_service.dart';

class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({super.key});

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  final List<EmergencyContact> _contacts =
      List.of(EmergencyContactsService.defaultContacts);

  void _togglePin(String id) {
    setState(() {
      final index = _contacts.indexWhere((c) => c.id == id);
      if (index != -1) {
        _contacts[index] =
            _contacts[index].copyWith(isPinned: !_contacts[index].isPinned);
      }
    });
  }

  void _deleteContact(String id) {
    setState(() {
      _contacts.removeWhere((c) => c.id == id);
    });
  }

  Future<void> _copyNumber(EmergencyContact contact) async {
    await Clipboard.setData(ClipboardData(text: contact.phone));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied ${contact.phone} (${contact.name})')),
    );
  }

  void _dialNumber(EmergencyContact contact) {
    final telUri = Uri(scheme: 'tel', path: contact.phone);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Dialing ${telUri.toString()}...')),
    );
  }

  Future<void> _showContactDialog({EmergencyContact? existing}) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final phoneController = TextEditingController(text: existing?.phone ?? '');
    String category = existing?.category ?? 'Emergency';
    const categories = ['Emergency', 'Utility', 'Medical', 'Family', 'Other'];

    final result = await showDialog<EmergencyContact>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'Add Contact' : 'Edit Contact'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone number'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: categories.contains(category) ? category : 'Other',
                decoration: const InputDecoration(labelText: 'Category'),
                items: categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => category = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final name = nameController.text.trim();
                final phone = phoneController.text.trim();
                if (name.isEmpty || phone.isEmpty) return;
                Navigator.pop(
                  context,
                  existing != null
                      ? existing.copyWith(
                          name: name,
                          phone: phone,
                          category: category,
                        )
                      : EmergencyContact(
                          id: 'ec-${DateTime.now().millisecondsSinceEpoch}',
                          name: name,
                          phone: phone,
                          category: category,
                        ),
                );
              },
              child: Text(existing == null ? 'Add' : 'Save'),
            ),
          ],
        ),
      ),
    );

    if (result == null) return;
    setState(() {
      if (existing != null) {
        final idx = _contacts.indexWhere((c) => c.id == existing.id);
        if (idx != -1) _contacts[idx] = result;
      } else {
        _contacts.add(result);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final sorted = EmergencyContactsService.sorted(_contacts);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Emergency Contacts',
                      style: textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Add, edit, delete, copy, pin & dial (tel:) numbers',
                      style: textTheme.bodyMedium
                          ?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: () => _showContactDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...sorted.map(
            (contact) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: contact.isPinned ? colors.primary : colors.outlineVariant,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: contact.isPinned
                              ? colors.primaryContainer
                              : colors.surfaceContainerHighest,
                          foregroundColor: contact.isPinned
                              ? colors.onPrimaryContainer
                              : colors.onSurfaceVariant,
                          child: Icon(
                            contact.isPinned
                                ? Icons.push_pin
                                : Icons.phone_outlined,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                contact.name,
                                style: textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              Text(
                                '${contact.category} • ${contact.phone}',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          tooltip: contact.isPinned ? 'Unpin' : 'Pin',
                          icon: Icon(
                            contact.isPinned
                                ? Icons.push_pin
                                : Icons.push_pin_outlined,
                          ),
                          onPressed: () => _togglePin(contact.id),
                        ),
                        IconButton(
                          tooltip: 'Copy number',
                          icon: const Icon(Icons.copy_outlined),
                          onPressed: () => _copyNumber(contact),
                        ),
                        IconButton(
                          tooltip: 'Edit',
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _showContactDialog(existing: contact),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _deleteContact(contact.id),
                        ),
                        const SizedBox(width: 4),
                        FilledButton.icon(
                          onPressed: () => _dialNumber(contact),
                          icon: const Icon(Icons.call, size: 16),
                          label: const Text('Dial'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
