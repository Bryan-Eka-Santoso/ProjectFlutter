import 'package:flutter/material.dart';
class PROFILPANTIKEBUTUHAN extends StatefulWidget {
	const PROFILPANTIKEBUTUHAN({super.key});
	@override
	PROFILPANTIKEBUTUHANState createState() => PROFILPANTIKEBUTUHANState();
}
class PROFILPANTIKEBUTUHANState extends State<PROFILPANTIKEBUTUHAN> {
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
															padding: const EdgeInsets.only( top: 11, bottom: 11, right: 15),
															margin: const EdgeInsets.only( bottom: 20),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 12, left: 15),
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
																																	color: Color(0xFFF5F5F5),
																																	fontSize: 12,
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( right: 2),
																															child: Text(
																																":",
																																style: TextStyle(
																																	color: Color(0xFFF5F5F5),
																																	fontSize: 12,
																																),
																															),
																														),
																														Text(
																															"30",
																															style: TextStyle(
																																color: Color(0xFFF5F5F5),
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
																											color: Color(0xFFF5F5F5),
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/v9ikm85t_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/yhduygzq_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/tf18ga0w_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/jqc8q746_expires_30_days.png",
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
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( left: 15),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 5),
																							width: 25,
																							height: 25,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/sm7msilr_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Info Panti Asuhan",
																							style: TextStyle(
																								color: Color(0xFFF5F5F5),
																								fontSize: 14,
																								fontWeight: FontWeight.bold,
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
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(100),
																		),
																		margin: const EdgeInsets.only( right: 15),
																		width: 50,
																		height: 50,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(100),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/a9sxvw2w_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( top: 5, right: 6),
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 1),
																							child: Text(
																								"Panti Asuhan Sejahtera",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 14,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Container(
																							margin: const EdgeInsets.only( right: 99),
																							child: Text(
																								"Lihat Lokasi",
																								style: TextStyle(
																									color: Color(0xFF53B1FD),
																									fontSize: 12,
																								),
																							),
																						),
																					]
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( top: 6),
																		width: 19,
																		height: 19,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/6jc8htg0_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( top: 13),
																		width: 25,
																		height: 25,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/jwgt2fhe_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 3),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.end,
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( right: 24),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 94),
																							child: Text(
																								"40",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Container(
																							margin: const EdgeInsets.only( right: 61),
																							child: Text(
																								"11.234",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Text(
																							"203,3 rb",
																							style: TextStyle(
																								color: Color(0xFF535861),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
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
															margin: const EdgeInsets.only( bottom: 15, left: 34, right: 34),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Postingan",
																		style: TextStyle(
																			color: Color(0xFF717680),
																			fontSize: 14,
																		),
																	),
																	Text(
																		"Pengikut",
																		style: TextStyle(
																			color: Color(0xFF717680),
																			fontSize: 14,
																		),
																	),
																	Text(
																		"Suka",
																		style: TextStyle(
																			color: Color(0xFF717680),
																			fontSize: 14,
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
															),
															padding: const EdgeInsets.all(15),
															margin: const EdgeInsets.only( bottom: 21, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		width: double.infinity,
																		child: Text(
																			"Panti Asuhan Sejahtera saat ini membina 60 anak, terdiri dari 10 balita dan 50 remaja, dengan pendampingan penuh dari 10 pengasuh. Setiap anak mendapatkan perawatan, pendidikan, dan dukungan agar dapat tumbuh sehat, mandiri, dan berdaya.",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 12,
																			),
																		),
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 14, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: InkWell(
																			onTap: () { print('Pressed'); },
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(5),
																						color: Color(0xFF53B1FD),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 5),
																					margin: const EdgeInsets.only( right: 20),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Ikuti",
																								style: TextStyle(
																									color: Color(0xFFFAFAFA),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						]
																					),
																				),
																			),
																		),
																	),
																	Expanded(
																		child: InkWell(
																			onTap: () { print('Pressed'); },
																			child: IntrinsicHeight(
																				child: Container(
																					decoration: BoxDecoration(
																						borderRadius: BorderRadius.circular(5),
																						color: Color(0xFF53B1FD),
																					),
																					padding: const EdgeInsets.symmetric(vertical: 5),
																					width: double.infinity,
																					child: Column(
																						children: [
																							Text(
																								"Pesan",
																								style: TextStyle(
																									color: Color(0xFFFAFAFA),
																									fontSize: 16,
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
													InkWell(
														onTap: () { print('Pressed'); },
														child: IntrinsicHeight(
															child: Container(
																decoration: BoxDecoration(
																	borderRadius: BorderRadius.circular(5),
																	color: Color(0xFF53B1FD),
																),
																padding: const EdgeInsets.symmetric(vertical: 5),
																margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
																width: double.infinity,
																child: Column(
																	children: [
																		Text(
																			"Donasi",
																			style: TextStyle(
																				color: Color(0xFFFAFAFA),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	]
																),
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 10),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				color: Color(0xFFFAFAFA),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				width: double.infinity,
																				child: Row(
																					mainAxisAlignment: MainAxisAlignment.center,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 3),
																							width: 15,
																							height: 15,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/jf56ckzt_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Postingan",
																							style: TextStyle(
																								color: Color(0xFF717680),
																								fontSize: 14,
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
																				color: Color(0xFFE9EAEB),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				width: double.infinity,
																				child: Row(
																					mainAxisAlignment: MainAxisAlignment.center,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 3),
																							width: 15,
																							height: 15,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/s0eqcnva_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Kebutuhan",
																							style: TextStyle(
																								color: Color(0xFF717680),
																								fontSize: 14,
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
															margin: const EdgeInsets.only( bottom: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 15, left: 10, right: 10),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(5),
																							),
																							margin: const EdgeInsets.only( right: 10),
																							height: 80,
																							width: double.infinity,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(5),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/x7vbi083_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 5),
																											width: 171,
																											child: Text(
																												"Kebutuhan Minyak Goreng 10 Liter\nBulan Januari 2026",
																												style: TextStyle(
																													color: Color(0xFF535861),
																													fontSize: 10,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										Container(
																											margin: const EdgeInsets.only( bottom: 5),
																											child: Text(
																												"13 Hari Lagi",
																												style: TextStyle(
																													color: Color(0xFF717680),
																													fontSize: 10,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( bottom: 5),
																												width: double.infinity,
																												child: Row(
																													mainAxisAlignment: MainAxisAlignment.spaceBetween,
																													children: [
																														Text(
																															"Tersedia",
																															style: TextStyle(
																																color: Color(0xFF717680),
																																fontSize: 10,
																															),
																														),
																														Text(
																															"3L Minyak Goreng",
																															style: TextStyle(
																																color: Color(0xFFFD853A),
																																fontSize: 10,
																																fontWeight: FontWeight.bold,
																															),
																														),
																													]
																												),
																											),
																										),
																										IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(5),
																													color: Color(0xFFFD853A),
																												),
																												width: double.infinity,
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.end,
																													children: [
																														Container(
																															decoration: BoxDecoration(
																																borderRadius: BorderRadius.only(
																																	topRight: Radius.circular(5),
																																	bottomRight: Radius.circular(5),
																																),
																																color: Color(0xFFD5D7DA),
																															),
																															width: 30,
																															height: 4,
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
																					),
																				]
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
															margin: const EdgeInsets.only( bottom: 56, left: 10, right: 10),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(5),
																			),
																			margin: const EdgeInsets.only( right: 10),
																			height: 80,
																			width: double.infinity,
																			child: ClipRRect(
																				borderRadius: BorderRadius.circular(5),
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ak2360ie_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			)
																		),
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 5),
																							width: 154,
																							child: Text(
																								"Kebutuhan Beras 100 KG Bulan Januari 2026",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 10,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Container(
																							margin: const EdgeInsets.only( bottom: 5),
																							child: Text(
																								"15 Hari Lagi",
																								style: TextStyle(
																									color: Color(0xFF717680),
																									fontSize: 10,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 5),
																								width: double.infinity,
																								child: Row(
																									mainAxisAlignment: MainAxisAlignment.spaceBetween,
																									children: [
																										Text(
																											"Tersedia",
																											style: TextStyle(
																												color: Color(0xFF717680),
																												fontSize: 10,
																											),
																										),
																										Text(
																											"70 KG Beras",
																											style: TextStyle(
																												color: Color(0xFFFD853A),
																												fontSize: 10,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									]
																								),
																							),
																						),
																						IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(5),
																									color: Color(0xFFFD853A),
																								),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.end,
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.only(
																													topRight: Radius.circular(5),
																													bottomRight: Radius.circular(5),
																												),
																												color: Color(0xFFD5D7DA),
																											),
																											width: 130,
																											height: 4,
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