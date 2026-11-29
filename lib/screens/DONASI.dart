import 'package:flutter/material.dart';
class DONASI extends StatefulWidget {
	const DONASI({super.key});
	@override
	DONASIState createState() => DONASIState();
}
class DONASIState extends State<DONASI> {
	String textField1 = '';
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: SafeArea(
				child: Container(
					constraints: const BoxConstraints.expand(),
					color: Color(0xFFFFFFFF),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Expanded(
								child: IntrinsicHeight(
									child: Container(
										color: Color(0xFFFAFAFA),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			color: Color(0xFF53B1FD),
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 17),
																							width: double.infinity,
																							child: Row(
																								mainAxisAlignment: MainAxisAlignment.spaceBetween,
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Row(
																												children: [
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 2),
																																child: Row(
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( right: 2),
																																			child: Text(
																																				"09",
																																				style: TextStyle(
																																					color: Color(0xFFFAFAFA),
																																					fontSize: 12,
																																				),
																																			),
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( right: 2),
																																			child: Text(
																																				":",
																																				style: TextStyle(
																																					color: Color(0xFFFAFAFA),
																																					fontSize: 12,
																																				),
																																			),
																																		),
																																		Text(
																																			"30",
																																			style: TextStyle(
																																				color: Color(0xFFFAFAFA),
																																				fontSize: 12,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Text(
																														"PM",
																														style: TextStyle(
																															color: Color(0xFFFAFAFA),
																															fontSize: 12,
																														),
																													),
																												]
																											),
																										),
																									),
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Row(
																												children: [
																													Container(
																														margin: const EdgeInsets.only( right: 8),
																														width: 14,
																														height: 14,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/c8bwte89_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 7),
																														width: 15,
																														height: 14,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/za7thyi5_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													IntrinsicWidth(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 8),
																																child: Column(
																																	children: [
																																		Container(
																																			width: 18,
																																			height: 16,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/9s3tbwp8_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														width: 18,
																														height: 11,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/qgfrtlvc_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																												]
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(5),
																													color: Color(0xFFFDFDFD),
																												),
																												padding: const EdgeInsets.only( left: 5, right: 5),
																												margin: const EdgeInsets.only( right: 15),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 6),
																															width: 20,
																															height: 20,
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4m7952eu_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														),
																														Expanded(
																															child: IntrinsicHeight(
																																child: Container(
																																	alignment: Alignment.center,
																																	margin: const EdgeInsets.only( right: 4),
																																	width: double.infinity,
																																	child: TextField(
																																		style: TextStyle(
																																			color: Color(0xFF717680),
																																			fontSize: 12,
																																		),
																																		onChanged: (value) { 
																																			setState(() { textField1 = value; });
																																		},
																																		decoration: InputDecoration(
																																			hintText: "Cari yang Membutuhkan",
																																			isDense: true,
																																			contentPadding: const EdgeInsets.symmetric(vertical: 6),
																																			border: InputBorder.none,
																																			focusedBorder: InputBorder.none,
																																			filled: false,
																																		),
																																	),
																																),
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(100),
																														color: Color(0xFFFDFDFD),
																													),
																													padding: const EdgeInsets.all(6),
																													margin: const EdgeInsets.only( right: 5),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																width: 18,
																																height: 18,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/e8hp9f7t_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																														]
																													),
																												),
																											),
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(100),
																														color: Color(0xFFFDFDFD),
																													),
																													padding: const EdgeInsets.all(6),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																width: 18,
																																height: 18,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ol1eu6et_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																														]
																													),
																												),
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 49, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 20, left: 15),
																							width: double.infinity,
																							child: Stack(
																								clipBehavior: Clip.none,
																								children: [
																									Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFF53B1FD),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(5),
																														color: Color(0xFFFAFAFA),
																													),
																													padding: const EdgeInsets.symmetric(vertical: 15),
																													width: double.infinity,
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( bottom: 15, left: 27, right: 27),
																																	width: double.infinity,
																																	child: Row(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			IntrinsicWidth(
																																				child: IntrinsicHeight(
																																					child: Container(
																																						margin: const EdgeInsets.only( right: 20),
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 5),
																																									width: 45,
																																									height: 45,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/78npo9p7_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Container(
																																									width: 43,
																																									child: Text(
																																										"Bencana\nAlam",
																																										style: TextStyle(
																																											color: Color(0xFF717680),
																																											fontSize: 10,
																																										),
																																										textAlign: TextAlign.center,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																			),
																																			Expanded(
																																				child: IntrinsicHeight(
																																					child: Container(
																																						margin: const EdgeInsets.only( right: 16),
																																						width: double.infinity,
																																						child: Column(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 5),
																																									width: 45,
																																									height: 45,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/lej9unmm_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Text(
																																									"Balita & Anak",
																																									style: TextStyle(
																																										color: Color(0xFF717680),
																																										fontSize: 10,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																			),
																																			Expanded(
																																				child: IntrinsicHeight(
																																					child: Container(
																																						margin: const EdgeInsets.only( right: 22),
																																						width: double.infinity,
																																						child: Column(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 5),
																																									width: 45,
																																									height: 45,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/nys33etj_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Container(
																																									width: 52,
																																									child: Text(
																																										"Bantuan\nKesehatan",
																																										style: TextStyle(
																																											color: Color(0xFF717680),
																																											fontSize: 10,
																																										),
																																										textAlign: TextAlign.center,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																			),
																																			Expanded(
																																				child: IntrinsicHeight(
																																					child: Container(
																																						width: double.infinity,
																																						child: Column(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 5),
																																									width: 45,
																																									height: 45,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/9c7ago9l_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Container(
																																									width: 53,
																																									child: Text(
																																										"Bantuan\nPendidikan",
																																										style: TextStyle(
																																											color: Color(0xFF717680),
																																											fontSize: 10,
																																										),
																																										textAlign: TextAlign.center,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( bottom: 15, left: 21, right: 33),
																																	width: double.infinity,
																																	child: Row(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Expanded(
																																				child: IntrinsicHeight(
																																					child: Container(
																																						margin: const EdgeInsets.only( right: 25),
																																						width: double.infinity,
																																						child: Column(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 5),
																																									width: 45,
																																									height: 45,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ngv4b7k1_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Text(
																																									"Lingkungan",
																																									style: TextStyle(
																																										color: Color(0xFF717680),
																																										fontSize: 10,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																			),
																																			Expanded(
																																				child: IntrinsicHeight(
																																					child: Container(
																																						margin: const EdgeInsets.only( right: 30),
																																						width: double.infinity,
																																						child: Column(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 5),
																																									width: 45,
																																									height: 45,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/7s426o6j_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Container(
																																									width: 43,
																																									child: Text(
																																										"Kegiatan\nSosial",
																																										style: TextStyle(
																																											color: Color(0xFF717680),
																																											fontSize: 10,
																																										),
																																										textAlign: TextAlign.center,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																			),
																																			Expanded(
																																				child: IntrinsicHeight(
																																					child: Container(
																																						margin: const EdgeInsets.only( right: 30),
																																						width: double.infinity,
																																						child: Column(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 5),
																																									width: 45,
																																									height: 45,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4vpqm88b_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Container(
																																									width: 29,
																																									child: Text(
																																										"Modal\nBisnis",
																																										style: TextStyle(
																																											color: Color(0xFF717680),
																																											fontSize: 10,
																																										),
																																										textAlign: TextAlign.center,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																			),
																																			Expanded(
																																				child: IntrinsicHeight(
																																					child: Container(
																																						width: double.infinity,
																																						child: Column(
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( bottom: 5),
																																									width: 45,
																																									height: 45,
																																									child: Image.network(
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/p00g2nlu_expires_30_days.png",
																																										fit: BoxFit.fill,
																																									)
																																								),
																																								Container(
																																									width: 36,
																																									child: Text(
																																										"Panti\nAsuhan",
																																										style: TextStyle(
																																											color: Color(0xFF717680),
																																											fontSize: 10,
																																										),
																																										textAlign: TextAlign.center,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															IntrinsicHeight(
																																child: Container(
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Container(
																																				width: 30,
																																				height: 30,
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/8huq9b85_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			),
																																		]
																																	),
																																),
																															),
																														]
																													),
																												),
																											),
																										]
																									),
																									Positioned(
																										top: 0,
																										left: 0,
																										right: 0,
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													gradient: LinearGradient(
																														begin: Alignment(-1, -1),
																														end: Alignment(-1, 1),
																														colors: [
																															Color(0xFF53B1FD),
																															Color(0xFFFAFAFA),
																														],
																													),
																												),
																												padding: const EdgeInsets.only( top: 10),
																												transform: Matrix4.translationValues(15, -49, 0),
																												width: double.infinity,
																												child: Column(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( bottom: 176),
																															child: Text(
																																"Temukan Kategori Donasi",
																																style: TextStyle(
																																	color: Color(0xFFFAFAFA),
																																	fontSize: 16,
																																	fontWeight: FontWeight.bold,
																																),
																															),
																														),
																													]
																												),
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 15, left: 15),
																						child: Text(
																							"Rekomendasi Bantu Kita",
																							style: TextStyle(
																								color: Color(0xFF535861),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 20, left: 15),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													padding: const EdgeInsets.only( right: 150),
																													decoration: BoxDecoration(
																														image: DecorationImage(
																															image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/33p5c7fx_expires_30_days.png"),
																															fit: BoxFit.fill
																														),
																													),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																margin: const EdgeInsets.only( bottom: 40),
																																width: 30,
																																height: 30,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/7i65nvtf_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																															Container(
																																width: 30,
																																height: 30,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4t4hukjx_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																														]
																													),
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFFA4A7AE),
																															width: 1,
																														),
																														borderRadius: BorderRadius.only(
																															bottomRight: Radius.circular(5),
																															bottomLeft: Radius.circular(5),
																														),
																														color: Color(0xFFFAFAFA),
																													),
																													padding: const EdgeInsets.only( top: 8, bottom: 8, left: 7, right: 7),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		margin: const EdgeInsets.only( bottom: 5),
																																		child: Row(
																																			children: [
																																				Container(
																																					margin: const EdgeInsets.only( right: 5),
																																					child: Text(
																																						"Cahaya Pendidikan",
																																						style: TextStyle(
																																							color: Color(0xFF717680),
																																							fontSize: 10,
																																						),
																																					),
																																				),
																																				Container(
																																					width: 13,
																																					height: 13,
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/nb9s15sb_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																															Container(
																																margin: const EdgeInsets.only( bottom: 10),
																																width: 153,
																																child: Text(
																																	"Bersama Hadirkan Harapan di Ruang Kelas",
																																	style: TextStyle(
																																		color: Color(0xFF535861),
																																		fontSize: 10,
																																		fontWeight: FontWeight.bold,
																																	),
																																),
																															),
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		margin: const EdgeInsets.only( bottom: 5),
																																		child: Row(
																																			children: [
																																				Container(
																																					margin: const EdgeInsets.only( right: 45),
																																					child: Text(
																																						"Terkumpul",
																																						style: TextStyle(
																																							color: Color(0xFF717680),
																																							fontSize: 10,
																																						),
																																					),
																																				),
																																				Text(
																																					"Rp120.170.000",
																																					style: TextStyle(
																																						color: Color(0xFF53B1FD),
																																						fontSize: 10,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																															Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(5),
																																	color: Color(0xFF53B1FD),
																																),
																																width: 166,
																																height: 4,
																																child: SizedBox(),
																															),
																														]
																													),
																												),
																											),
																										),
																									]
																								),
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( bottom: 15, left: 15),
																						child: Text(
																							"Program Bantu Kita",
																							style: TextStyle(
																								color: Color(0xFF535861),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( right: 150),
																								margin: const EdgeInsets.only( left: 15),
																								decoration: BoxDecoration(
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/fmjdbt2p_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											width: 30,
																											height: 30,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ofeaqjpj_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									]
																								),
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0xFFD5D7DA),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(5),
																color: Color(0xFFFAFAFA),
																boxShadow: [
																	BoxShadow(
																		color: Color(0x40000000),
																		blurRadius: 20,
																		offset: Offset(0, 5),
																	),
																],
															),
															padding: const EdgeInsets.only( top: 1),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.only(
																				bottomRight: Radius.circular(5),
																				bottomLeft: Radius.circular(5),
																			),
																			color: Color(0xFF53B1FD),
																		),
																		margin: const EdgeInsets.only( bottom: 11),
																		width: 40,
																		height: 4,
																		child: SizedBox(),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 13, left: 35, right: 35),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: Container(
																							margin: const EdgeInsets.only( right: 30),
																							height: 34,
																							width: double.infinity,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/6dg5b8g6_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							margin: const EdgeInsets.only( right: 30),
																							height: 34,
																							width: double.infinity,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/dajxovia_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							margin: const EdgeInsets.only( right: 30),
																							height: 34,
																							width: double.infinity,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/wxqo95dx_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							margin: const EdgeInsets.only( right: 30),
																							height: 34,
																							width: double.infinity,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/euw3zxi0_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							height: 34,
																							width: double.infinity,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/fiwzxpc5_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		color: Color(0xFFA4A7AE),
																		width: 200,
																		height: 2,
																		child: SizedBox(),
																	),
																]
															),
														),
													),
												],
											)
										),
									),
								),
							),
						],
					),
				),
			),
		);
	}
}