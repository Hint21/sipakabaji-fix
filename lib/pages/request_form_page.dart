import 'package:material_ui/material_ui.dart';

import '../models/help_request.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// Halaman Formulir Ajukan Bantuan.
/// Mengembalikan `true` lewat Navigator.pop jika pengguna memilih
/// "Lihat Aktivitas" setelah mengirim permintaan.
class RequestFormPage extends StatefulWidget {
  const RequestFormPage({super.key, required this.onSubmit});

  final void Function(
    String title,
    HelpType type,
    String description,
    String location,
  )
  onSubmit;

  @override
  State<RequestFormPage> createState() => _RequestFormPageState();
}

class _RequestFormPageState extends State<RequestFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  HelpType _type = HelpType.barang;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final title = _titleController.text.trim();
    widget.onSubmit(
      title,
      _type,
      _descriptionController.text.trim(),
      _locationController.text.trim(),
    );
    _showSuccessDialog(title);
  }

  Future<void> _showSuccessDialog(String title) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.check_circle_rounded,
          color: AppColors.primary,
          size: 40,
        ),
        title: const Text('Permintaan Terkirim'),
        content: Text(
          'Permintaan "$title" sudah tampil di daftar bantuan dengan status '
          'Menunggu Bantuan.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context, false);
            },
            child: const Text('Tutup'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context, true);
            },
            child: const Text('Lihat Aktivitas'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SipakabajiAppBar(title: 'Ajukan Bantuan'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Ceritakan kebutuhan Anda',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Isi data di bawah ini. Permintaan Anda akan langsung terlihat '
                'oleh warga sekitar.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textMuted,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 22),

              const _FieldLabel('Nama Kebutuhan'),
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  hintText: 'Contoh: Butuh kursi roda',
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) return 'Nama kebutuhan wajib diisi.';
                  if (text.length < 5) return 'Minimal 5 karakter.';
                  return null;
                },
              ),
              const SizedBox(height: 18),

              const _FieldLabel('Jenis Bantuan'),
              Row(
                children: [
                  Expanded(
                    child: _TypeOption(
                      type: HelpType.barang,
                      selected: _type == HelpType.barang,
                      onTap: () => setState(() => _type = HelpType.barang),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _TypeOption(
                      type: HelpType.jasa,
                      selected: _type == HelpType.jasa,
                      onTap: () => setState(() => _type = HelpType.jasa),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              const _FieldLabel('Deskripsi Kebutuhan'),
              TextFormField(
                controller: _descriptionController,
                maxLines: 4,
                textInputAction: TextInputAction.newline,
                decoration: const InputDecoration(
                  hintText:
                      'Jelaskan kebutuhan, jumlah, atau waktu yang diinginkan',
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) return 'Deskripsi kebutuhan wajib diisi.';
                  if (text.length < 10) {
                    return 'Ceritakan sedikit lebih detail (minimal 10 karakter).';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),

              const _FieldLabel('Lokasi'),
              TextFormField(
                controller: _locationController,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  hintText: 'Contoh: Jl. Tamalanrea Raya, Makassar',
                  prefixIcon: Icon(
                    Icons.place_outlined,
                    color: AppColors.textMuted,
                  ),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) return 'Lokasi wajib diisi.';
                  return null;
                },
              ),
              const SizedBox(height: 26),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.send_rounded),
                  label: const Text('Kirim Permintaan'),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'Data tersimpan di perangkat ini (data contoh).',
                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.textDark,
        ),
      ),
    );
  }
}

/// Pilihan jenis bantuan yang besar dan mudah ditekan.
class _TypeOption extends StatelessWidget {
  const _TypeOption({
    required this.type,
    required this.selected,
    required this.onTap,
  });

  final HelpType type;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primarySoft : AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 1.8 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                type.icon,
                size: 22,
                color: selected ? AppColors.primary : AppColors.textMuted,
              ),
              const SizedBox(width: 8),
              Text(
                type.label,
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? AppColors.primary : AppColors.textDark,
                ),
              ),
              const Spacer(),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.circle_outlined,
                size: 20,
                color: selected ? AppColors.primary : AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
