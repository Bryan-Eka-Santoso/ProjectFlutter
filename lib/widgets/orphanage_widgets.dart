import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/orphanage.dart';
import '../services/firestore_photo_service.dart' show maxFirestorePhotoChars;
import 'package:image_picker/image_picker.dart';

class DataPanel<T> extends StatelessWidget {
  final Stream<T> stream;
  final Widget Function(T data) builder;
  const DataPanel({super.key, required this.stream, required this.builder});
  @override
  Widget build(BuildContext context) => StreamBuilder<T>(
    stream: stream,
    builder: (context, snap) {
      if (snap.hasError) return Center(child: Padding(padding: const EdgeInsets.all(16),
        child: Text('Gagal memuat data: ${snap.error}', textAlign: TextAlign.center)));
      if (snap.connectionState == ConnectionState.waiting && !snap.hasData) {
        return const Center(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator()));
      }
      return builder(snap.data as T);
    });
}
class RemotePhoto extends StatelessWidget {
  final String url;
  const RemotePhoto(this.url, {super.key});
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Image.network(url, width: double.infinity, height: 180, fit: BoxFit.cover,
      errorBuilder: (_, error, stack) => const SizedBox(height: 90,
        child: Center(child: Text('Foto tidak dapat dimuat')))));
}
/// Base64 photo for Spark. Existing remote URLs remain supported by RemotePhoto.
/// The full image can be enlarged, including a receipt with small text.
class FirestorePhoto extends StatelessWidget {
  final String photoBase64;
  const FirestorePhoto(this.photoBase64, {super.key});
  @override
  Widget build(BuildContext context) {
    try {
      if (photoBase64.isEmpty || photoBase64.length > maxFirestorePhotoChars) {
        return const Text('Foto tidak tersedia atau terlalu besar.');
      }
      final bytes = base64Decode(photoBase64);
      return InkWell(
        onTap: () => showDialog<void>(context: context, builder: (ctx) => Dialog(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Flexible(child: InteractiveViewer(
              maxScale: 5,
              child: Image.memory(bytes, fit: BoxFit.contain,
                errorBuilder: (_, error, stack) => const Text('Foto tidak dapat dimuat.')),
            )),
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Tutup')),
          ]),
        )),
        child: ClipRRect(borderRadius: BorderRadius.circular(12),
          child: Image.memory(bytes, width: double.infinity, height: 220, fit: BoxFit.contain,
            errorBuilder: (_, error, stack) => const SizedBox(height: 90,
              child: Center(child: Text('Foto tidak dapat dimuat.'))))),
      );
    } on FormatException {
      return const Text('Data foto tidak valid.');
    }
  }
}
class PhotoPickerField extends StatelessWidget {
  final XFile? photo;
  final ValueChanged<XFile?> onChanged;
  const PhotoPickerField({super.key, required this.photo, required this.onChanged});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    OutlinedButton.icon(icon: const Icon(Icons.add_photo_alternate_outlined),
      label: Text(photo == null ? 'Pilih foto JPEG / PNG' : 'Ganti foto: ${photo!.name}'),
      onPressed: () async {
        try {
          final image = await ImagePicker().pickImage(source: ImageSource.gallery, maxWidth: 1400, maxHeight: 1400, imageQuality: 85);
          if (image != null && context.mounted) onChanged(image);
        } catch (e) {
          if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal membuka galeri: $e')));
        }
      }),
    if (photo != null) TextButton(onPressed: () => onChanged(null), child: const Text('Hapus foto')),
    const Text('Foto dikompresi sebelum disimpan di Firestore. Gunakan foto yang aman dibagikan. Jangan unggah wajah anak yang dapat dikenali atau dokumen berisi data pribadi.'),
  ]);
}
void showOrphanageError(BuildContext context, Object error) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal: $error')));
}
String? requiredText(String? text) => text == null || text.trim().isEmpty ? 'Wajib diisi' : null;
String? positiveInt(String? text) => (int.tryParse(text ?? '') ?? 0) <= 0 ? 'Masukkan bilangan bulat positif' : null;

class LiveNeedCard extends StatelessWidget {
  final NeedRecord need;
  final VoidCallback onTap;
  const LiveNeedCard({super.key,required this.need,required this.onTap});
  @override
  Widget build(BuildContext context)=>Card(child:InkWell(onTap:onTap,borderRadius:BorderRadius.circular(12),
    child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(need.orphanageName,style:const TextStyle(fontWeight:FontWeight.bold)),
      Text(need.verified?'Terverifikasi':'Belum terverifikasi'),
      Text(need.title,style:Theme.of(context).textTheme.titleMedium),
      const SizedBox(height:8),LinearProgressIndicator(value:need.progress,minHeight:7),
      const SizedBox(height:8),Text('${need.collectedQty}/${need.targetQty} ${need.unit} • ${rupiah(need.pricePerUnit)} per ${need.unit}'),
      Text('Batas waktu: ${dateLabel(need.deadline)}'),
    ]))));
}
