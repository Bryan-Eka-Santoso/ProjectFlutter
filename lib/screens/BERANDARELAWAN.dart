import 'package:flutter/material.dart';
class BERANDARELAWAN extends StatefulWidget {
	const BERANDARELAWAN({super.key});
	@override
	BERANDARELAWANState createState() => BERANDARELAWANState();
}
class BERANDARELAWANState extends State<BERANDARELAWAN> {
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
											padding: const EdgeInsets.only( top: 82),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 48),
															width: double.infinity,
															child: Stack(
																clipBehavior: Clip.none,
																children: [
																	Column(
																		crossAxisAlignment: CrossAxisAlignment.start,
																		children: [
																			IntrinsicHeight(
																				child: Container(
																					padding: const EdgeInsets.symmetric(vertical: 6),
																					width: double.infinity,
																					child: Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							IntrinsicHeight(
																								child: Container(
																									margin: const EdgeInsets.only( bottom: 59),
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
																															width: double.infinity,
																															child: Column(
																																crossAxisAlignment: CrossAxisAlignment.start,
																																children: [
																																	IntrinsicHeight(
																																		child: Container(
																																			margin: const EdgeInsets.only( bottom: 50),
																																			width: double.infinity,
																																			child: SingleChildScrollView(
																																				scrollDirection: Axis.horizontal,
																																				child: Row(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						IntrinsicWidth(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(5),
																																										color: Color(0xFFFDFDFD),
																																										boxShadow: [
																																											BoxShadow(
																																												color: Color(0x40000000),
																																												blurRadius: 10,
																																												offset: Offset(0, 5),
																																											),
																																										],
																																									),
																																									padding: const EdgeInsets.only( top: 25, bottom: 10, left: 10, right: 10),
																																									margin: const EdgeInsets.symmetric(horizontal: 15),
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											IntrinsicWidth(
																																												child: IntrinsicHeight(
																																													child: Container(
																																														margin: const EdgeInsets.only( left: 165),
																																														child: Stack(
																																															clipBehavior: Clip.none,
																																															children: [
																																																Column(
																																																	children: [
																																																		Container(
																																																			width: 120,
																																																			height: 120,
																																																			child: Image.network(
																																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ywj4tm6w_expires_30_days.png",
																																																				fit: BoxFit.fill,
																																																			)
																																																		),
																																																	]
																																																),
																																																Positioned(
																																																	top: 0,
																																																	right: 90,
																																																	width: 195,
																																																	height: 24,
																																																	child: Container(
																																																		transform: Matrix4.translationValues(0, -15, 0),
																																																		child: Text(
																																																			"Bantu Panti Terdekatmu",
																																																			style: TextStyle(
																																																				color: Color(0xFF0A0D12),
																																																				fontSize: 16,
																																																				fontWeight: FontWeight.bold,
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
																																												margin: const EdgeInsets.only( bottom: 16),
																																												width: 166,
																																												child: Text(
																																													"Temukan panti asuhan dan panti sosial terdekat, lalu salurkan bantuanmu dengan mudah dan tepat sasaran.",
																																													style: TextStyle(
																																														color: Color(0xFF717680),
																																														fontSize: 10,
																																													),
																																												),
																																											),
																																											InkWell(
																																												onTap: () { print('Pressed'); },
																																												child: IntrinsicWidth(
																																													child: IntrinsicHeight(
																																														child: Container(
																																															decoration: BoxDecoration(
																																																borderRadius: BorderRadius.circular(3),
																																																color: Color(0xFFFD853A),
																																															),
																																															padding: const EdgeInsets.only( top: 3, bottom: 3, left: 21, right: 21),
																																															child: Column(
																																																crossAxisAlignment: CrossAxisAlignment.start,
																																																children: [
																																																	Text(
																																																		"Cari Sekarang",
																																																		style: TextStyle(
																																																			color: Color(0xFFFAFAFA),
																																																			fontSize: 12,
																																																			fontWeight: FontWeight.bold,
																																																		),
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
																																						),
																																						IntrinsicWidth(
																																							child: IntrinsicHeight(
																																								child: Container(
																																									decoration: BoxDecoration(
																																										borderRadius: BorderRadius.circular(5),
																																										color: Color(0xFFFDFDFD),
																																										boxShadow: [
																																											BoxShadow(
																																												color: Color(0x40000000),
																																												blurRadius: 10,
																																												offset: Offset(0, 5),
																																											),
																																										],
																																									),
																																									padding: const EdgeInsets.only( top: 25, bottom: 10, left: 10, right: 10),
																																									child: Column(
																																										crossAxisAlignment: CrossAxisAlignment.start,
																																										children: [
																																											IntrinsicWidth(
																																												child: IntrinsicHeight(
																																													child: Container(
																																														margin: const EdgeInsets.only( left: 165),
																																														child: Stack(
																																															clipBehavior: Clip.none,
																																															children: [
																																																Column(
																																																	children: [
																																																		Container(
																																																			width: 120,
																																																			height: 120,
																																																			child: Image.network(
																																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ywj4tm6w_expires_30_days.png",
																																																				fit: BoxFit.fill,
																																																			)
																																																		),
																																																	]
																																																),
																																																Positioned(
																																																	top: 0,
																																																	right: 90,
																																																	width: 195,
																																																	height: 24,
																																																	child: Container(
																																																		transform: Matrix4.translationValues(0, -15, 0),
																																																		child: Text(
																																																			"Bantu Panti Terdekatmu",
																																																			style: TextStyle(
																																																				color: Color(0xFF0A0D12),
																																																				fontSize: 16,
																																																				fontWeight: FontWeight.bold,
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
																																												margin: const EdgeInsets.only( bottom: 16),
																																												width: 166,
																																												child: Text(
																																													"Temukan panti asuhan dan panti sosial terdekat, lalu salurkan bantuanmu dengan mudah dan tepat sasaran.",
																																													style: TextStyle(
																																														color: Color(0xFF717680),
																																														fontSize: 10,
																																													),
																																												),
																																											),
																																											InkWell(
																																												onTap: () { print('Pressed'); },
																																												child: IntrinsicWidth(
																																													child: IntrinsicHeight(
																																														child: Container(
																																															decoration: BoxDecoration(
																																																borderRadius: BorderRadius.circular(3),
																																																color: Color(0xFFFD853A),
																																															),
																																															padding: const EdgeInsets.only( top: 3, bottom: 3, left: 21, right: 21),
																																															child: Column(
																																																crossAxisAlignment: CrossAxisAlignment.start,
																																																children: [
																																																	Text(
																																																		"Cari Sekarang",
																																																		style: TextStyle(
																																																			color: Color(0xFFFAFAFA),
																																																			fontSize: 12,
																																																			fontWeight: FontWeight.bold,
																																																		),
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
																																						),
																																					],
																																				)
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
																												bottom: 0,
																												left: 15,
																												right: 15,
																												child: IntrinsicHeight(
																													child: Container(
																														decoration: BoxDecoration(
																															border: Border.all(
																																color: Color(0xFFA4A7AE),
																																width: 1,
																															),
																															borderRadius: BorderRadius.circular(5),
																															color: Color(0xFFFAFAFA),
																														),
																														padding: const EdgeInsets.only( top: 3, bottom: 3, left: 3, right: 22),
																														transform: Matrix4.translationValues(0, 44, 0),
																														width: double.infinity,
																														child: Column(
																															crossAxisAlignment: CrossAxisAlignment.start,
																															children: [
																																IntrinsicHeight(
																																	child: Container(
																																		width: double.infinity,
																																		child: Row(
																																			children: [
																																				Container(
																																					margin: const EdgeInsets.only( right: 5),
																																					width: 60,
																																					height: 59,
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/cc13de7n_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				),
																																				IntrinsicWidth(
																																					child: IntrinsicHeight(
																																						child: Column(
																																							children: [
																																								IntrinsicWidth(
																																									child: IntrinsicHeight(
																																										child: Row(
																																											children: [
																																												Container(
																																													margin: const EdgeInsets.only( right: 7),
																																													child: Text(
																																														"Rp**********",
																																														style: TextStyle(
																																															color: Color(0xFF0A0D12),
																																															fontSize: 12,
																																															fontWeight: FontWeight.bold,
																																														),
																																													),
																																												),
																																												Container(
																																													width: 1,
																																													height: 14,
																																													child: Image.network(
																																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/e5tvf2ve_expires_30_days.png",
																																														fit: BoxFit.fill,
																																													)
																																												),
																																											]
																																										),
																																									),
																																								),
																																								Text(
																																									"Dompet Donasi",
																																									style: TextStyle(
																																										color: Color(0xFF535861),
																																										fontSize: 10,
																																									),
																																								),
																																							]
																																						),
																																					),
																																				),
																																				Expanded(
																																					child: Container(
																																						width: double.infinity,
																																						child: SizedBox(),
																																					),
																																				),
																																				IntrinsicWidth(
																																					child: IntrinsicHeight(
																																						child: Column(
																																							crossAxisAlignment: CrossAxisAlignment.start,
																																							children: [
																																								Container(
																																									margin: const EdgeInsets.only( right: 19),
																																									child: Text(
																																										"7 Donasi",
																																										style: TextStyle(
																																											color: Color(0xFF0A0D12),
																																											fontSize: 12,
																																											fontWeight: FontWeight.bold,
																																										),
																																									),
																																								),
																																								Text(
																																									"Otomatis Aktif",
																																									style: TextStyle(
																																										color: Color(0xFF535861),
																																										fontSize: 10,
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
																									decoration: BoxDecoration(
																										border: Border.all(
																											color: Color(0xFF53B1FD),
																											width: 1,
																										),
																										borderRadius: BorderRadius.circular(5),
																										color: Color(0xFFFAFAFA),
																									),
																									padding: const EdgeInsets.only( top: 15, bottom: 15, left: 27, right: 27),
																									margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
																									width: double.infinity,
																									child: Row(
																										children: [
																											Expanded(
																												child: IntrinsicHeight(
																													child: Container(
																														margin: const EdgeInsets.only( right: 28),
																														width: double.infinity,
																														child: Column(
																															children: [
																																Container(
																																	margin: const EdgeInsets.only( bottom: 5),
																																	width: 45,
																																	height: 45,
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/m12tiaap_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																),
																																Text(
																																	"Mendesak",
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
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/zokb30sk_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																),
																																Text(
																																	"Sekitar",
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
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/wuc2u6la_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																),
																																Text(
																																	"Bantu",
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
																														width: double.infinity,
																														child: Column(
																															children: [
																																Container(
																																	margin: const EdgeInsets.only( bottom: 5),
																																	width: 45,
																																	height: 45,
																																	child: Image.network(
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/6mqm62rv_expires_30_days.png",
																																		fit: BoxFit.fill,
																																	)
																																),
																																Text(
																																	"Rutin",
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
																										]
																									),
																								),
																							),
																							Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(5),
																								),
																								margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
																								height: 220,
																								width: double.infinity,
																								child: ClipRRect(
																									borderRadius: BorderRadius.circular(5),
																									child: Image.network(
																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/xito5b3a_expires_30_days.png",
																										fit: BoxFit.fill,
																									)
																								)
																							),
																							Container(
																								margin: const EdgeInsets.only( left: 15),
																								child: Text(
																									"Kebutuhan Mendesak Panti Asuhan",
																									style: TextStyle(
																										color: Color(0xFF535861),
																										fontSize: 16,
																										fontWeight: FontWeight.bold,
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
																				color: Color(0xFF53B1FD),
																				padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																				transform: Matrix4.translationValues(0, -82, 0),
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/5o241s01_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														),
																														Container(
																															margin: const EdgeInsets.only( right: 7),
																															width: 15,
																															height: 14,
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/oyz3bgf2_expires_30_days.png",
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
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/cr8jnmt0_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/n40ncmz2_expires_30_days.png",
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
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/y2ynlhcc_expires_30_days.png",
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
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/939wjav2_expires_30_days.png",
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
																																		"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/zvd7uw0m_expires_30_days.png",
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
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.only(
																				bottomRight: Radius.circular(5),
																				bottomLeft: Radius.circular(5),
																			),
																			color: Color(0xFF53B1FD),
																		),
																		margin: const EdgeInsets.only( bottom: 11, left: 31),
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/80w3yxhl_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4wl3hbgs_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/f2jh1gzq_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/li2djq0i_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							height: 34,
																							width: double.infinity,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/oab5j17j_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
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
																						color: Color(0xFFA4A7AE),
																						width: 200,
																						height: 2,
																						child: SizedBox(),
																					),
																				]
																			),
																		),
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