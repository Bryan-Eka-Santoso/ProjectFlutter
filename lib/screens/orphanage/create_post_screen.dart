import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../services/orphanage_service.dart';
import '../../models/orphanage.dart';
import '../../widgets/orphanage_widgets.dart';

class CreatePostScreen extends StatefulWidget {
  final String? orphanageId;
  const CreatePostScreen({super.key, this.orphanageId});
  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}
class _CreatePostScreenState extends State<CreatePostScreen> {
  final _service = OrphanageService();
  final _form = GlobalKey<FormState>();
  final _desc = TextEditingController(), _title = TextEditingController(),
    _period = TextEditingController(), _unit = TextEditingController(),
    _price = TextEditingController(), _quantity = TextEditingController();
  String _type = 'Postingan';
  XFile? _photo;
  DateTime? _deadline;
  bool _busy = false, _safePhoto = false;
  late final Future<Orphanage?> _owner;
  @override
  void initState() {
    super.initState();
    _owner = widget.orphanageId == null
       ? _service.findOwnedOrphanage()
       : _service.requireOwner(widget.orphanageId!);
  }
  @override
  void dispose() {
    for (final c in [_desc,_title,_period,_unit,_price,_quantity]) { c.dispose(); }
    super.dispose();
  }
  Future<void> _publish(Orphanage p) async {
    if (!_form.currentState!.validate()) return;
    if (_photo != null && !_safePhoto) {
      showOrphanageError(context, 'Konfirmasi keamanan foto terlebih dahulu.'); return;
    }
    if (_type == 'Kebutuhan' && _deadline == null) {
      showOrphanageError(context, 'Pilih batas waktu kebutuhan.'); return;
    }
    setState(() => _busy = true);
    try {
      if (_type == 'Postingan') {
        await _service.createPost(orphanageId:p.id, description:_desc.text, photo:_photo);
      } else {
        await _service.createNeed(orphanageId:p.id, title:_title.text, description:_desc.text,
          period:_period.text, unit:_unit.text, pricePerUnit:int.parse(_price.text),
          targetQty:int.parse(_quantity.text), deadline:_deadline!, photo:_photo);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$_type berhasil disimpan ke Firebase.')));
      Navigator.pop(context, true);
    } catch(e) { if (mounted) showOrphanageError(context,e); }
    finally { if (mounted) setState(() => _busy = false); }
  }
  Widget _field(TextEditingController c, String label, {bool number = false, int lines = 1}) =>
    Padding(padding: const EdgeInsets.only(bottom: 12), child: TextFormField(controller:c,
      maxLines:lines, keyboardType:number ? TextInputType.number : TextInputType.text,
      decoration:InputDecoration(labelText:label), validator:number ? positiveInt : requiredText));
  @override
  Widget build(BuildContext context) => Scaffold(appBar:AppBar(title:const Text('Tambah Postingan / Kebutuhan')),
    body:FutureBuilder<Orphanage?>(future:_owner,builder:(context,s) {
      if(s.connectionState == ConnectionState.waiting) return const Center(child:CircularProgressIndicator());
      if(s.hasError || s.data == null) return Center(child:Padding(padding:const EdgeInsets.all(20),
        child:Text(s.hasError ? 'Gagal: ${s.error}' : 'Daftarkan profil panti melalui menu Info Panti Asuhan terlebih dahulu.')));
      return Form(key:_form,child:ListView(padding:const EdgeInsets.all(16),children:[
        Text(s.data!.name,style:Theme.of(context).textTheme.titleLarge),
        const SizedBox(height:12),
        SegmentedButton<String>(segments:const [
          ButtonSegment(value:'Postingan',label:Text('Postingan')),
          ButtonSegment(value:'Kebutuhan',label:Text('Kebutuhan'))],
          selected:{_type}, onSelectionChanged:_busy ? null : (v)=>setState(()=>_type=v.first)),
        const SizedBox(height:16),
        if(_type == 'Kebutuhan') ...[
          _field(_title,'Nama kebutuhan'),_field(_period,'Periode kebutuhan'),
          _field(_unit,'Satuan (kg, pcs, liter, dll.)'),_field(_price,'Harga per satuan (Rp)',number:true),
          _field(_quantity,'Target jumlah',number:true),
          OutlinedButton.icon(icon:const Icon(Icons.calendar_month),
            label:Text('Batas waktu: ${dateLabel(_deadline)}'),onPressed:_busy?null:() async {
              final now=DateTime.now();
              final date=await showDatePicker(context:context,initialDate:now.add(const Duration(days:7)),
                firstDate:now,lastDate:DateTime(now.year+5));
              if(date!=null && mounted) setState(()=>_deadline=DateTime(date.year,date.month,date.day,23,59,59));
            }), const SizedBox(height:12)],
        _field(_desc,'Deskripsi $_type',lines:4),
        if(!_busy) PhotoPickerField(photo:_photo,onChanged:(v)=>setState((){_photo=v;_safePhoto=false;})),
        if(_photo!=null) CheckboxListTile(value:_safePhoto,onChanged:_busy?null:(v)=>setState(()=>_safePhoto=v??false),
          title:const Text('Foto aman dipublikasikan, tanpa wajah anak yang dapat dikenali')),
        const SizedBox(height:16),
        ElevatedButton(onPressed:_busy?null:()=>_publish(s.data!),child:Text(_busy?'Menyimpan...':'Publikasikan $_type')),
      ]));
    }));
}
