import 'package:flutter/material.dart';
import '../../services/orphanage_service.dart';
import '../../services/location_service.dart';
import '../../widgets/orphanage_widgets.dart';

class CreateOrphanageScreen extends StatefulWidget {
  const CreateOrphanageScreen({super.key});
  @override
  State<CreateOrphanageScreen> createState() => _CreateOrphanageScreenState();
}
class _CreateOrphanageScreenState extends State<CreateOrphanageScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController(), _address = TextEditingController(),
    _description = TextEditingController(), _lat = TextEditingController(), _lng = TextEditingController();
  bool _busy = false;
  @override
  void dispose() {
    for(final c in [_name, _address, _description, _lat, _lng]) { c.dispose(); }
    super.dispose();
  }
  Future<void> _gps() async {
    setState(() => _busy = true);
    try {
      final p = await LocationService().currentPosition();
      if (!mounted) return;
      _lat.text = p.latitude.toStringAsFixed(6);
      _lng.text = p.longitude.toStringAsFixed(6);
    } catch (e) { if(mounted) showOrphanageError(context, e); }
    finally { if(mounted) setState(() => _busy = false); }
  }
  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final id = await OrphanageService().createOrphanage(name: _name.text, address: _address.text,
        description: _description.text, lat: double.parse(_lat.text), lng: double.parse(_lng.text));
      if (mounted) Navigator.pop(context, id);
    } catch (e) { if(mounted) showOrphanageError(context, e); }
    finally { if(mounted) setState(() => _busy = false); }
  }
  Widget _field(TextEditingController c, String label, {double? max}) => Padding(
    padding: const EdgeInsets.only(bottom: 12), child: TextFormField(controller: c,
      decoration: InputDecoration(labelText: label),
      keyboardType: max == null ? TextInputType.text : const TextInputType.numberWithOptions(decimal:true,signed:true),
      validator: max == null ? requiredText : (v) {
        final n = double.tryParse(v ?? '');
        return n == null || !n.isFinite || n.abs() > max ? 'Koordinat tidak valid' : null;
      }));
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Daftarkan Panti Asuhan')),
    body: Form(key: _form, child: ListView(padding: const EdgeInsets.all(16), children: [
      _field(_name, 'Nama panti'), _field(_address, 'Alamat'), _field(_description, 'Deskripsi'),
      OutlinedButton.icon(onPressed: _busy ? null : _gps, icon: const Icon(Icons.my_location),
        label: const Text('Gunakan lokasi saat ini')),
      _field(_lat, 'Latitude', max:90), _field(_lng, 'Longitude', max:180),
      const Text('Profil baru belum terverifikasi. Verifikasi dilakukan oleh administrator.'),
      const SizedBox(height:16),
      ElevatedButton(onPressed: _busy ? null : _save, child: Text(_busy ? 'Memproses...' : 'Simpan profil')),
    ])));
}
