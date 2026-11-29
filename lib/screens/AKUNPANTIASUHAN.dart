import 'package:flutter/material.dart';
class AKUNPANTIASUHAN extends StatefulWidget {
	const AKUNPANTIASUHAN({super.key});
	@override
	AKUNPANTIASUHANState createState() => AKUNPANTIASUHANState();
}
class AKUNPANTIASUHANState extends State<AKUNPANTIASUHAN> {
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
															color: Color(0xFF53B1FD),
															padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
															margin: const EdgeInsets.only( bottom: 15),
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/9w7wn42u_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/q7nhmay7_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/kcibukmg_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ao29kgpz_expires_30_days.png",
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/jumbkz4s_expires_30_days.png",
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/nkpaemcr_expires_30_days.png",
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/y240uqf7_expires_30_days.png",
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
															margin: const EdgeInsets.only( bottom: 15, left: 15, right: 42),
															width: double.infinity,
															child: Row(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(200),
																		),
																		margin: const EdgeInsets.only( right: 20),
																		width: 70,
																		height: 70,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(200),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/df416mrf_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( top: 8, right: 7),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 5),
																							child: Text(
																								"Panti Asuhan Sejahtera",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Text(
																							"Lihat Profil",
																							style: TextStyle(
																								color: Color(0xFF53B1FD),
																								fontSize: 14,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( top: 11),
																		width: 18,
																		height: 18,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/8s1mngvl_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 15),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 15, left: 15),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 10),
																			width: 30,
																			height: 30,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/97ywyyma_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Aktivitas Tersimpan",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 16,
																			),
																		),
																	]
																),
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		color: Color(0xFFD5D7DA),
																		margin: const EdgeInsets.only( bottom: 15),
																		height: 1,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 12, left: 15),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 10),
																							width: 30,
																							height: 30,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/vh6y4bex_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Pengaturan",
																							style: TextStyle(
																								color: Color(0xFF717680),
																								fontSize: 16,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	Container(
																		color: Color(0xFFD5D7DA),
																		height: 1,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																]
															),
														),
													),
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 15, left: 15),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 10),
																			width: 30,
																			height: 30,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/5cuxi4mn_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Dompet Donasi",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 16,
																			),
																		),
																	]
																),
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 15),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 15, left: 15),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 10),
																			width: 30,
																			height: 30,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/8gpkjhjq_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Tentang Bantu Kita",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 16,
																			),
																		),
																	]
																),
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 15),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 15, left: 15),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 10),
																			width: 30,
																			height: 30,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/z63sf90k_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Syarat & Ketentuan",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 16,
																			),
																		),
																	]
																),
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 15),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 12, left: 15, right: 15),
																width: double.infinity,
																child: Row(
																	crossAxisAlignment: CrossAxisAlignment.start,
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 10),
																			width: 30,
																			height: 30,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/wydtzok9_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Container(
																			margin: const EdgeInsets.only( top: 3, right: 10),
																			child: Text(
																				"Akuntabilitas dan Transparasi",
																				style: TextStyle(
																					color: Color(0xFF717680),
																					fontSize: 16,
																				),
																			),
																		),
																		Container(
																			width: 30,
																			height: 30,
																			child: SizedBox(),
																		),
																	]
																),
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 15),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 15, left: 15),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 10),
																			width: 30,
																			height: 30,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/g9o1keg1_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Bantuan & Dukungan",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 16,
																			),
																		),
																	]
																),
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 62),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		color: Color(0xFFD5D7DA),
																		margin: const EdgeInsets.only( bottom: 15),
																		height: 1,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 15, left: 15),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 10),
																							width: 30,
																							height: 30,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/jx3jk8ly_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Keluar",
																							style: TextStyle(
																								color: Color(0xFF717680),
																								fontSize: 16,
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	Container(
																		color: Color(0xFFD5D7DA),
																		height: 1,
																		width: double.infinity,
																		child: SizedBox(),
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 11),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.end,
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.only(
																								bottomRight: Radius.circular(5),
																								bottomLeft: Radius.circular(5),
																							),
																							color: Color(0xFF53B1FD),
																						),
																						margin: const EdgeInsets.only( right: 32),
																						width: 40,
																						height: 4,
																						child: SizedBox(),
																					),
																				]
																			),
																		),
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/hsgl4hny_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/1eh04gsl_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/l7lhxlk7_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/lw5ka0by_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																					),
																					Expanded(
																						child: Container(
																							height: 34,
																							width: double.infinity,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/x6w73bis_expires_30_days.png",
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