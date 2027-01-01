import 'package:flutter/material.dart';
import '../../data/dummy_data.dart' show OrphanageNeed;
import '../../models/orphanage.dart';
import '../../services/orphanage_service.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/orphanage_widgets.dart';

class OrphanageNeedDetailScreen extends StatelessWidget {
  final OrphanageNeed? need;
  final String? needId;
  const OrphanageNeedDetailScreen({super.key,this.need,this.needId});
  @override
  Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Kebutuhan Panti')),
    body:DataPanel<NeedRecord?>(stream:OrphanageService().watchNeed(needId ?? need!.id),builder:(n){
      if(n==null) return const Center(child:Text('Kebutuhan tidak ditemukan di Firebase.'));
      final active=n.deadline!=null && n.deadline!.isAfter(DateTime.now()) && n.collectedQty<n.targetQty;
      return ListView(padding:const EdgeInsets.all(16),children:[
        if(n.photoBase64.isNotEmpty) FirestorePhoto(n.photoBase64)
        else if(n.mediaUrls.isNotEmpty) RemotePhoto(n.mediaUrls.first) else const SizedBox(height:150,
          child:Icon(Icons.inventory_2_rounded,size:72)),
        const SizedBox(height:12),
        if(n.verified) VerifiedBadge(label:n.orphanageName) else Text(n.orphanageName),
        Text(n.title,style:Theme.of(context).textTheme.headlineSmall),
        Text(n.period), Text(n.location), const SizedBox(height:12),Text(n.description),
        const SizedBox(height:16),LinearProgressIndicator(value:n.progress,minHeight:8),
        const SizedBox(height:8),Text('Terkumpul ${n.collectedQty} dari ${n.targetQty} ${n.unit}'),
        Text('Batas waktu: ${dateLabel(n.deadline)}'),
        Card(child:ListTile(title:const Text('Harga per satuan'),trailing:Text('${rupiah(n.pricePerUnit)} / ${n.unit}'))),
        OutlinedButton(onPressed:()=>Navigator.pushNamed(context,'/orphanage-profile',arguments:n.orphanageId),
          child:const Text('Lihat profil panti')),
        ElevatedButton(onPressed:active?(){
          // Aktifkan hanya setelah route dan transaksi Matthew mendukung targetType need.
          const ready=bool.fromEnvironment('NEED_CHECKOUT_READY',defaultValue:false);
          if(!ready){
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text(
              'Kebutuhan siap. Checkout menunggu integrasi pembayaran Matthew.')));
            return;
          }
          Navigator.pushNamed(context,'/donation-checkout',arguments:NeedCheckoutTarget(n));
        }:null,child:Text(active?'Bantu Penuhi Kebutuhan':'Kebutuhan selesai / kedaluwarsa')),
      ]);
    }));
}
