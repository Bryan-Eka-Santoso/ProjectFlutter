import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/bryan/shared/bryan_widgets.dart';
import '../../models/orphanage.dart';
import '../../providers/auth_provider.dart';
import '../../services/orphanage_service.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/orphanage_widgets.dart';
import 'create_orphanage_screen.dart';

class OrphanageProfileScreen extends StatefulWidget {
  final String? orphanageId;
  const OrphanageProfileScreen({super.key, this.orphanageId});
  @override
  State<OrphanageProfileScreen> createState()=>_OrphanageProfileScreenState();
}
class _OrphanageProfileScreenState extends State<OrphanageProfileScreen> {
  final _service=OrphanageService();
  late final Future<Orphanage?> _owned;
  String? _selected;
  @override
  void initState() {
    super.initState();
    _selected=widget.orphanageId;
    _owned=widget.orphanageId==null ? _service.findOwnedOrphanage() : Future<Orphanage?>.value(null);
  }
  Future<void> _register() async {
    final id=await Navigator.push<String>(context,MaterialPageRoute(builder:(_)=>const CreateOrphanageScreen()));
    if(id!=null && mounted) setState(()=>_selected=id);
  }
  Future<void> _seed(String id) async {
    final yes = await showDialog<bool>(context: context, builder: (context) => AlertDialog(
      title: const Text('Buat data DEMO?'),
      content: const Text('Satu postingan dan satu kebutuhan bertanda DEMO akan disimpan ke Firebase kelompok. Gunakan akun panti pengujian.'),
      actions: [TextButton(onPressed:()=>Navigator.pop(context,false),child:const Text('Batal')),
        ElevatedButton(onPressed:()=>Navigator.pop(context,true),child:const Text('Buat DEMO'))]));
    if(yes!=true || !mounted)return;
    try { await _service.seedDemo(id);
      if(mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Data demo tersedia.')));
    } catch(e) { if(mounted) showOrphanageError(context,e); }
  }
  @override
  Widget build(BuildContext context) {
    final auth=context.watch<AuthProvider>();
    final selected=_selected;
    if(selected!=null) return _profile(selected, auth.uid);
    return FutureBuilder<Orphanage?>(future:_owned,builder:(context,s) {
      if(s.connectionState==ConnectionState.waiting) return const Scaffold(body:Center(child:CircularProgressIndicator()));
      if(s.hasError) return Scaffold(appBar:AppBar(title:const Text('Info Panti Asuhan')),body:Center(child:Text('Gagal: ${s.error}')));
      final id=s.data?.id;
      if(id!=null) return _profile(id,auth.uid);
      return Scaffold(appBar:AppBar(title:const Text('Info Panti Asuhan')),
        body:Column(children:[
          if(auth.user?.isOrphanage==true) Padding(padding:const EdgeInsets.all(12),
            child:ElevatedButton.icon(onPressed:_register,icon:const Icon(Icons.add_home),label:const Text('Daftarkan profil panti saya'))),
          Expanded(child:DataPanel<List<Orphanage>>(stream:_service.watchOrphanages(),builder:(list)=>list.isEmpty
            ? const Center(child:Text('Belum ada panti terdaftar.'))
            : ListView(children:list.map((p)=>ListTile(leading:const Icon(Icons.home_work_outlined),
              title:Text(p.name),subtitle:Text(p.address),trailing:const Icon(Icons.chevron_right),
              onTap:()=>setState(()=>_selected=p.id))).toList()))),
        ]));
    });
  }
  Widget _profile(String id,String? uid)=>DataPanel<Orphanage?>(stream:_service.watchOrphanage(id),builder:(p) {
    if(p==null) return Scaffold(appBar:AppBar(title:const Text('Info Panti Asuhan')),
      body:const Center(child:Text('Panti tidak ditemukan.')));
    final owner=p.ownerUid==uid;
    return DefaultTabController(length:2,child:Scaffold(
      appBar:AppBar(title:const Text('Info Panti Asuhan'),actions:[
        if(owner) IconButton(tooltip:'Tambah Postingan / Kebutuhan',icon:const Icon(Icons.add_box_outlined),
          onPressed:()=>Navigator.pushNamed(context,'/create-post',arguments:p.id))]),
      body:NestedScrollView(headerSliverBuilder:(_,__)=>[
        SliverToBoxAdapter(child:Padding(padding:const EdgeInsets.all(16),child:Column(children:[
          CircleAvatar(radius:36,backgroundImage:p.photoUrl.isEmpty?null:NetworkImage(p.photoUrl),
            child:p.photoUrl.isEmpty?const Icon(Icons.home_work_rounded,size:36):null),
          const SizedBox(height:10),
          if(p.verified) VerifiedBadge(label:p.name) else Text(p.name,style:Theme.of(context).textTheme.titleLarge),
          Text(p.verified?'Terverifikasi':'Belum terverifikasi'),
          const SizedBox(height:4),Text(p.address,textAlign:TextAlign.center),
          const SizedBox(height:8),Text(p.description,textAlign:TextAlign.center),
          const SizedBox(height:14),
          OutlinedButton.icon(onPressed:()=>Navigator.pushNamed(context,'/nearby'),
            icon:const Icon(Icons.location_on_outlined),label:const Text('Lihat panti sekitar')),
          if(!owner && uid!=null) ...[
            const SizedBox(height:8),
            ChatWithOrphanageButton(
              ownerUid: p.ownerUid,
              orphanageName: p.name,
              label: 'Kirim Pesan',
            ),
          ],
          if(owner) ...[
            const SizedBox(height:8),
            TextButton(onPressed:()=>_seed(p.id),child:const Text('Buat data DEMO')),
            const SizedBox(height:8),
            ElevatedButton.icon(onPressed:()=>Navigator.pushNamed(context,'/create-post',arguments:p.id),
              icon:const Icon(Icons.add),label:const Text('Tambah postingan / kebutuhan')),
          ],
          const SizedBox(height:6),
        ]))),
        const SliverAppBar(pinned:true,automaticallyImplyLeading:false,toolbarHeight:0,
          bottom:TabBar(tabs:[Tab(text:'Postingan'),Tab(text:'Kebutuhan')]))
      ],body:TabBarView(children:[
        DataPanel<List<OrphanagePost>>(stream:_service.watchPosts(p.id),builder:(posts)=>posts.isEmpty
          ? const Center(child:Text('Belum ada postingan.'))
          : ListView.builder(padding:const EdgeInsets.fromLTRB(16,12,16,28),itemCount:posts.length,itemBuilder:(_,i){
            final post=posts[i];
            return Card(child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text(p.name,style:const TextStyle(fontWeight:FontWeight.bold)),Text(dateLabel(post.createdAt)),
              if(post.photoBase64.isNotEmpty) FirestorePhoto(post.photoBase64)
              else if(post.mediaUrls.isNotEmpty) RemotePhoto(post.mediaUrls.first),
              const SizedBox(height:8),Text(post.description),
            ])));
          })),
        DataPanel<List<NeedRecord>>(stream:_service.watchNeeds(orphanageId:p.id),builder:(needs)=>needs.isEmpty
          ? const Center(child:Text('Belum ada kebutuhan.'))
          : ListView(padding:const EdgeInsets.fromLTRB(16,12,16,28),children:needs.map((n)=>LiveNeedCard(need:n,
              onTap:()=>Navigator.pushNamed(context,'/orphanage-need',arguments:n))).toList())),
      ]))));
  });
}
