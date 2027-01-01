import 'package:flutter_test/flutter_test.dart';
import '../lib/models/orphanage.dart';

NeedRecord fixture(int collected, int target) => NeedRecord(id:'need-001',orphanageId:'panti-001',
  orphanageName:'Panti DEMO',title:'Beras',period:'Demo',collectedQty:collected,targetQty:target,
  unit:'kg',pricePerUnit:15000,location:'Surabaya',description:'Pengujian',
  deadline:DateTime.now().add(const Duration(days:5)),verified:false,mediaUrls:[]);

void main() {
  test('Progress kebutuhan aman dari pembagian nol dan melebihi target',(){
    expect(fixture(2,4).progress,0.5);
    expect(fixture(7,4).progress,1.0);
    expect(fixture(0,0).progress,0.0);
    expect(fixture(-1,4).progress,0.0);
  });
  test('Kontrak checkout tetap menargetkan kebutuhan asli',(){
    final target=NeedCheckoutTarget(fixture(2,4));
    expect(target.targetType,'need');
    expect(target.targetId,'need-001');
    expect(target.collected,30000);
    expect(target.target,60000);
  });
  test('Format rupiah dan tanggal',(){
    expect(rupiah(1250000),'Rp1.250.000');
    expect(dateLabel(DateTime(2026,12,31)),'31/12/2026');
    expect(remainingDays(DateTime(2000)),0);
  });
}
