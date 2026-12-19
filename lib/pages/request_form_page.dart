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
    const fieldStyle = TextStyle(fontSize: 17, color: AppColors.textDark);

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
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Isi data di bawah ini. Permintaan Anda akan langsung terlihat '
                'oleh warga sekitar.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textMuted,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 22),

              const _FieldLabel('Nama Kebutuhan'),
              TextFormField(
                controller: _titleController,
                style: fieldStyle,
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'Contoh: Butuh kursi roda',
                ),
                validator: (value) {
                  if ((value?.trim() ?? '').isEmpty) {
                    return 'Nama kebutuhan wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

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
              const SizedBox(height: 20),

              const _FieldLabel('Deskripsi Kebutuhan (boleh dikosongkan)'),
              TextFormField(
                controller: _descriptionController,
                style: fieldStyle,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                textCapitalization: TextCapitalization.sentences,
                minLines: 3,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText:
                      'Contoh: Saya butuh ditemani kontrol ke rumah sakit '
                      'hari Kamis pagi',
                  helperText: 'Boleh dikosongkan jika belum ingin menjelaskan.',
                  helperMaxLines: 2,
                ),
              ),
              const SizedBox(height: 20),

              const _FieldLabel('Lokasi'),
              TextFormField(
                controller: _locationController,
                style: fieldStyle,
                textInputAction: TextInputAction.done,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'Contoh: Jl. Tamalanrea Raya, Makassar',
                  prefixIcon: Icon(
                    Icons.place_outlined,
                    color: AppColors.textMuted,
                    size: 24,
                  ),
                ),
                validator: (value) {
                  if ((value?.trim() ?? '').isEmpty) {
                    return 'Lokasi wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 26),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.send_rounded, size: 24),
                  label: const Text('Kirim Permintaan'),
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'Data tersimpan di perangkat ini (data contoh).',
                  style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                  textAlign: TextAlign.center,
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
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.textDark,
          height: 1.3,
        ),
      ),
    );
  }
}

/// Tombol pilihan jenis bantuan yang besar dan mudah ditekan.
/// Pilihan aktif berwarna hijau tua dengan ikon centang putih.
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
    final Color foreground = selected ? Colors.white : AppColors.textDark;

    return Material(
      color: selected ? AppColors.primary : AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          constraints: const BoxConstraints(minHeight: 60),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 2 : 1.4,
            ),
          ),
          child: Row(
            children: [
              Icon(
                type.icon,
                size: 26,
                color: selected ? Colors.white : AppColors.textMuted,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  type.label,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: foreground,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.circle_outlined,
                size: 24,
                color: selected ? Colors.white : AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
