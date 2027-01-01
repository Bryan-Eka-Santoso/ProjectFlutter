import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../models/orphanage.dart';
import '../../services/orphanage_service.dart';
import '../../services/location_service.dart';
import '../../widgets/orphanage_widgets.dart';

class NearbyScreen extends StatefulWidget {
  const NearbyScreen({super.key});
  @override
  State<NearbyScreen> createState()=>_NearbyScreenState();
}
class _NearbyScreenState extends State<NearbyScreen> {
  final _service=OrphanageService();
  final _locations=LocationService();
  late final Stream<List<Orphanage>> _stream=_service.watchOrphanages();
  Position? _position;
  bool _busy=false;
  String? _error;
  Future<void> _locate() async {
    setState((){_busy=true;_error=null;});
    try{
      final position=await _locations.currentPosition();
      if(mounted) setState(()=>_position=position);
    }catch(e){if(mounted) setState(()=>_error=e.toString());}
    finally{if(mounted) setState(()=>_busy=false);}
  }
  double? _distance(Orphanage p)=>_position==null?null:_locations.distanceKm(_position!,p);
  @override
  Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Panti Asuhan Sekitar')),
    body:Column(children:[
      Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        ElevatedButton.icon(onPressed:_busy?null:_locate,icon:const Icon(Icons.my_location),
          label:Text(_busy?'Mencari lokasi...':'Gunakan lokasi saya')),
        Text(_position==null?'Izinkan GPS untuk mengurutkan panti berdasarkan jarak.':'Diurutkan berdasarkan jarak garis lurus.'),
        if(_error!=null) Text(_error!,style:TextStyle(color:Theme.of(context).colorScheme.error)),
      ])),
      Expanded(child:DataPanel<List<Orphanage>>(stream:_stream,builder:(items){
        final list=[...items]..sort((a,b){
          if(_position==null) return a.name.compareTo(b.name);
          return (_distance(a)??double.infinity).compareTo(_distance(b)??double.infinity);
        });
        if(list.isEmpty) return const Center(child:Text('Belum ada panti yang terdaftar.'));
        return ListView.builder(padding:const EdgeInsets.symmetric(horizontal:12),itemCount:list.length,itemBuilder:(_,i){
          final p=list[i];
          final distance=_distance(p);
          final status=p.verified?'Terverifikasi':'Belum terverifikasi';
          final distanceText=distance==null?'':' • ${distance.toStringAsFixed(1)} km';
          return Card(child:ListTile(leading:const Icon(Icons.home_work_outlined),
            title:Text(p.name),subtitle:Text('${p.address}\n$status$distanceText'),
            isThreeLine:true,trailing:const Icon(Icons.chevron_right),
            onTap:()=>Navigator.pushNamed(context,'/orphanage-profile',arguments:p.id)));
        });
      })),
    ]));
}
