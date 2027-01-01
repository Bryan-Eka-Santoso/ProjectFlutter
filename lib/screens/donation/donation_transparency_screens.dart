import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../data/dummy_data.dart' show DonationCampaign;
import '../../models/orphanage.dart';
import '../../services/transparency_service.dart';
import '../../widgets/orphanage_widgets.dart';

/// Account entry point: select an actual Firestore campaign, never a hardcoded ID.
class CampaignTransparencyPickerScreen extends StatefulWidget {
  const CampaignTransparencyPickerScreen({super.key});
  @override
  State<CampaignTransparencyPickerScreen> createState() => _CampaignTransparencyPickerScreenState();
}
class _CampaignTransparencyPickerScreenState extends State<CampaignTransparencyPickerScreen> {
  late final Stream<List<CampaignSummary>> _campaigns = TransparencyService().watchCampaigns();
  bool _busy = false;
  Future<void> _openDemo() async {
    final confirmed = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
      title: const Text('Buka simulasi transparansi?'),
      content: const Text('Dana Rp500.000 dan 10 donatur adalah data fiktif. Pencairan dan laporan DEMO disimpan terpisah dari kampanye asli; tidak ada transaksi uang. Gunakan foto bukti fiktif tanpa data pribadi.'),
      actions: [TextButton(onPressed:()=>Navigator.pop(ctx,false), child: const Text('Batal')),
        ElevatedButton(onPressed:()=>Navigator.pop(ctx,true), child: const Text('Buka DEMO'))],
    ));
    if (confirmed != true || !mounted) return;
    setState(()=>_busy=true);
    try {
      final id = await TransparencyService(demo:true).openDemo();
      if(mounted) await Navigator.push(context,MaterialPageRoute(builder:(_)=>FundUsageScreen(targetId:id,demo:true)));
    } catch(e) { if(mounted) showOrphanageError(context,e); }
    finally { if(mounted) setState(()=>_busy=false); }
  }
  @override
  Widget build(BuildContext context) {
    final owner = context.watch<AuthProvider>().user?.isOrphanage == true;
    return Scaffold(appBar:AppBar(title:const Text('Akuntabilitas & Transparansi')),
      body:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
        if(owner) Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
          OutlinedButton.icon(onPressed:_busy?null:_openDemo,icon:const Icon(Icons.science_outlined),
            label:Text(_busy?'Memuat DEMO...':'Buka transparansi DEMO')),
          const Text('Simulasi terpisah, bukan donasi nyata.'),
        ])),
        Padding(padding:const EdgeInsets.symmetric(horizontal:16,vertical:8),
          child:Text('Kampanye dari Firebase',style:Theme.of(context).textTheme.titleMedium)),
        Expanded(child:DataPanel<List<CampaignSummary>>(stream:_campaigns,builder:(items){
          if(items.isEmpty) return const Center(child:Padding(padding:EdgeInsets.all(20),
            child:Text('Belum ada kampanye asli. Tunggu data dari fitur donasi Matthew.',textAlign:TextAlign.center)));
          return ListView.builder(padding:const EdgeInsets.symmetric(horizontal:12),itemCount:items.length,itemBuilder:(_,i){
            final c=items[i];
            return Card(child:ListTile(title:Text(c.title),subtitle:Text(c.organizerName),
              trailing:const Icon(Icons.chevron_right),
              onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>FundUsageScreen(targetId:c.id)))));
          });
        })),
      ]));
  }
}

class _DemoNotice extends StatelessWidget {
  const _DemoNotice();
  @override
  Widget build(BuildContext context)=>Card(color:Theme.of(context).colorScheme.tertiaryContainer,
    child:const Padding(padding:EdgeInsets.all(12),child:Text(
      'MODE DEMO — angka dan bukti di sini fiktif, bukan pembayaran atau dana nyata.',
      style:TextStyle(fontWeight:FontWeight.w600))));
}

class FundUsageScreen extends StatelessWidget {
  final DonationCampaign? campaign;
  final String? targetId;
  final bool demo;
  const FundUsageScreen({super.key,this.campaign,this.targetId,this.demo=false})
    : assert(campaign != null || targetId != null);
  String get id => targetId ?? campaign!.id;
  @override
  Widget build(BuildContext context) {
    final service=TransparencyService(demo:demo);
    return Scaffold(appBar:AppBar(title:Text(demo?'Informasi Penggunaan Dana (DEMO)':'Informasi Penggunaan Dana')),
      body:DataPanel<CampaignSummary?>(stream:service.watchCampaign(id),builder:(c){
        if(c==null) return Center(child:Column(mainAxisSize:MainAxisSize.min,children:[
          const Text('Kampanye belum tersedia di Firebase.'),
          TextButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const CampaignTransparencyPickerScreen())),child:const Text('Pilih kampanye'))]));
        return DataPanel<List<DisbursementRecord>>(stream:service.watchDisbursements(c.id),builder:(records){
          final paid=records.fold<int>(0,(sum,d)=>sum+d.amount);
          return ListView(padding:const EdgeInsets.all(16),children:[
            if(demo) const _DemoNotice(),
            Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text(c.title,style:Theme.of(context).textTheme.titleLarge),Text(c.organizerName),
              const Divider(),_InfoRow(label:'Jumlah donatur (data kampanye)',value:'${c.donorCount}'),
              _InfoRow(label:'Dana terkumpul',value:rupiah(c.collected)),
              _InfoRow(label:'Pencairan tercatat',value:rupiah(paid)),
              _InfoRow(label:'Sisa dana tercatat',value:rupiah(c.collected-paid)),
            ]))),
            ElevatedButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>FundDisbursementScreen(targetId:id,demo:demo))),
              icon:const Icon(Icons.account_balance),label:Text('Riwayat pencairan (${records.length})')),
            OutlinedButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>ActivityReportScreen(targetId:id,demo:demo))),
              icon:const Icon(Icons.article_outlined),label:const Text('Laporan kegiatan')),
          ]);
        });
      }));
  }
}
class FundDisbursementScreen extends StatelessWidget {
  final DonationCampaign? campaign;
  final String? targetId;
  final bool demo;
  const FundDisbursementScreen({super.key,this.campaign,this.targetId,this.demo=false})
    : assert(campaign != null || targetId != null);
  String get id => targetId ?? campaign!.id;
  @override
  Widget build(BuildContext context) {
    final service=TransparencyService(demo:demo);
    return Scaffold(appBar:AppBar(title:Text(demo?'Pencairan Dana (DEMO)':'Riwayat Pencairan Dana'),actions:[
      _ManageAction(service:service,campaignId:id,receipt:true),
    ]),body:DataPanel<List<DisbursementRecord>>(stream:service.watchDisbursements(id),builder:(records){
      if(records.isEmpty) return const Center(child:Text('Belum ada pencairan tercatat.'));
      return ListView.builder(padding:const EdgeInsets.all(16),itemCount:records.length,itemBuilder:(_,i){
        final r=records[i];
        return Card(child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          if(demo) const Text('SIMULASI'),
          Text(dateLabel(r.date)),Text('Pencairan ${rupiah(r.amount)}',style:Theme.of(context).textTheme.titleMedium),
          const SizedBox(height:8),Text(r.description),const SizedBox(height:8),
          if(r.receiptBase64.isNotEmpty) ...[const Text('Bukti pencairan'),FirestorePhoto(r.receiptBase64)]
          else if(r.receiptUrl.isNotEmpty) ...[const Text('Bukti pencairan'),RemotePhoto(r.receiptUrl)],
        ])));
      });
    }));
  }
}
class ActivityReportScreen extends StatelessWidget {
  final DonationCampaign? campaign;
  final String? targetId;
  final bool demo;
  const ActivityReportScreen({super.key,this.campaign,this.targetId,this.demo=false})
    : assert(campaign != null || targetId != null);
  String get id => targetId ?? campaign!.id;
  @override
  Widget build(BuildContext context) {
    final service=TransparencyService(demo:demo);
    return Scaffold(appBar:AppBar(title:Text(demo?'Laporan Kegiatan (DEMO)':'Laporan Kegiatan'),actions:[
      _ManageAction(service:service,campaignId:id,receipt:false),
    ]),body:DataPanel<List<ActivityReport>>(stream:service.watchReports(id),builder:(reports){
      if(reports.isEmpty) return const Center(child:Text('Belum ada laporan kegiatan.'));
      return ListView.builder(padding:const EdgeInsets.all(16),itemCount:reports.length,itemBuilder:(_,i){
        final r=reports[i];
        return Card(child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          if(demo) const Text('SIMULASI'),
          Text(dateLabel(r.date)),Text(r.title,style:Theme.of(context).textTheme.titleMedium),
          const SizedBox(height:8),Text(r.description),
          if(r.photoBase64.isNotEmpty) Padding(padding:const EdgeInsets.only(top:8),child:FirestorePhoto(r.photoBase64))
          else for(final url in r.photoUrls) Padding(padding:const EdgeInsets.only(top:8),child:RemotePhoto(url)),
        ])));
      });
    }));
  }
}
class _ManageAction extends StatelessWidget {
  final TransparencyService service;
  final String campaignId;
  final bool receipt;
  const _ManageAction({required this.service,required this.campaignId,required this.receipt});
  @override
  Widget build(BuildContext context)=>FutureBuilder<bool>(future:service.canManage(campaignId),builder:(context,s){
    if(s.data!=true) return const SizedBox.shrink();
    return IconButton(tooltip:receipt?'Catat pencairan':'Tambah laporan',icon:const Icon(Icons.add),
      onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>_TransparencyForm(
        service:service,campaignId:campaignId,receipt:receipt))));
  });
}
class _TransparencyForm extends StatefulWidget {
  final TransparencyService service;
  final String campaignId;
  final bool receipt;
  const _TransparencyForm({required this.service,required this.campaignId,required this.receipt});
  @override
  State<_TransparencyForm> createState()=>_TransparencyFormState();
}
class _TransparencyFormState extends State<_TransparencyForm> {
  final _key=GlobalKey<FormState>();
  final _title=TextEditingController(),_description=TextEditingController(),_amount=TextEditingController();
  DateTime _date=DateTime.now();
  XFile? _photo;
  bool _safe=false,_busy=false;
  @override
  void dispose(){_title.dispose();_description.dispose();_amount.dispose();super.dispose();}
  Future<void> _save() async {
    if(!_key.currentState!.validate())return;
    if(widget.receipt && _photo==null){showOrphanageError(context,'Bukti pencairan wajib diunggah.');return;}
    if(_photo!=null&&!_safe){showOrphanageError(context,'Pastikan foto aman dibagikan.');return;}
    setState(()=>_busy=true);
    try {
      if(widget.receipt){
        await widget.service.addDisbursement(campaignId:widget.campaignId,amount:int.parse(_amount.text),
          date:_date,description:_description.text,receipt:_photo!);
      }else{
        await widget.service.addReport(campaignId:widget.campaignId,title:_title.text,
          description:_description.text,date:_date,photo:_photo);
      }
      if(mounted){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Data berhasil dicatat.')));Navigator.pop(context);}
    }catch(e){if(mounted)showOrphanageError(context,e);}
    finally{if(mounted)setState(()=>_busy=false);}
  }
  @override
  Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(widget.receipt?'Catat pencairan':'Tambah laporan')),
    body:Form(key:_key,child:ListView(padding:const EdgeInsets.all(16),children:[
      if(widget.service.demo) const _DemoNotice(),
      if(widget.receipt) ...[
        const Text('Hanya pencatatan pencairan yang telah dilakukan. Aplikasi tidak memindahkan uang. Gunakan tanda terima yang telah disamarkan.'),
        TextFormField(controller:_amount,keyboardType:TextInputType.number,validator:positiveInt,
          decoration:const InputDecoration(labelText:'Nominal pencairan (Rp)')),
      ]else TextFormField(controller:_title,validator:requiredText,decoration:const InputDecoration(labelText:'Judul laporan')),
      const SizedBox(height:12),
      TextFormField(controller:_description,validator:requiredText,maxLines:4,
        decoration:const InputDecoration(labelText:'Keterangan')),
      const SizedBox(height:12),
      OutlinedButton.icon(icon:const Icon(Icons.calendar_month),label:Text(dateLabel(_date)),
        onPressed:_busy?null:()async{
          final date=await showDatePicker(context:context,initialDate:_date,firstDate:DateTime(2020),lastDate:DateTime.now());
          if(date!=null&&mounted)setState(()=>_date=date);
        }),
      if(!_busy)PhotoPickerField(photo:_photo,onChanged:(v)=>setState((){_photo=v;_safe=false;})),
      if(_photo!=null)CheckboxListTile(value:_safe,onChanged:_busy?null:(v)=>setState(()=>_safe=v??false),
        title:const Text('Foto tidak menampilkan data pribadi atau wajah anak yang dapat dikenali')),
      const SizedBox(height:16),
      ElevatedButton(onPressed:_busy?null:_save,child:Text(_busy?'Menyimpan...':'Simpan')),
    ])));
}
class _InfoRow extends StatelessWidget {
  final String label,value;
  const _InfoRow({required this.label,required this.value});
  @override
  Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.symmetric(vertical:5),
    child:Row(children:[Expanded(child:Text(label)),Flexible(child:Text(value,textAlign:TextAlign.end,
      style:const TextStyle(fontWeight:FontWeight.bold)))]));
}
/// Tampilan data paid dari kontrak donations Matthew; tidak menggunakan daftar dummy.
class DonorHistoryScreen extends StatelessWidget {
  final DonationCampaign campaign;
  const DonorHistoryScreen({super.key,required this.campaign});
  @override
  Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Riwayat Donatur')),
    body:DataPanel<List<PublicDonation>>(stream:TransparencyService().watchPublicDonations(campaign.id),builder:(items){
      if(items.isEmpty)return const Center(child:Text('Belum ada donasi berhasil.'));
      return ListView.builder(padding:const EdgeInsets.all(16),itemCount:items.length,itemBuilder:(_,i){
        final d=items[i];
        return Card(child:ListTile(leading:const Icon(Icons.person_outline),title:Text(d.displayName),
          subtitle:Text('${rupiah(d.amount)} • ${dateLabel(d.paidAt)}')));
      });
    }));
}
class PrayersScreen extends StatelessWidget {
  final DonationCampaign campaign;
  const PrayersScreen({super.key,required this.campaign});
  @override
  Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Doa dan Dukungan')),
    body:DataPanel<List<PublicDonation>>(stream:TransparencyService().watchPublicDonations(campaign.id),builder:(items){
      final prayers=items.where((d)=>d.prayer.trim().isNotEmpty).toList();
      if(prayers.isEmpty)return const Center(child:Text('Belum ada doa atau dukungan.'));
      return ListView.builder(padding:const EdgeInsets.all(16),itemCount:prayers.length,itemBuilder:(_,i){
        final d=prayers[i];
        return Card(child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text(d.displayName,style:const TextStyle(fontWeight:FontWeight.bold)),
          Text(dateLabel(d.paidAt)),const SizedBox(height:8),Text(d.prayer),
        ])));
      });
    }));
}
