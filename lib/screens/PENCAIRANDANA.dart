import 'package:flutter/material.dart';
class PENCAIRANDANA extends StatefulWidget {
	const PENCAIRANDANA({super.key});
	@override
	PENCAIRANDANAState createState() => PENCAIRANDANAState();
}
class PENCAIRANDANAState extends State<PENCAIRANDANA> {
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
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 245),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							color: Color(0xFF53B1FD),
																							padding: const EdgeInsets.only( top: 11, bottom: 11, right: 15),
																							margin: const EdgeInsets.only( bottom: 144),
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
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/rrgedss5_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	Container(
																																		margin: const EdgeInsets.only( right: 7),
																																		width: 15,
																																		height: 14,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/01cqdgyg_expires_30_days.png",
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
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/f98gef37_expires_30_days.png",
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
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/mlywmhhc_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/oaxwunlr_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														),
																														Text(
																															"Pencairan Dana (1)",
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
																							margin: const EdgeInsets.symmetric(horizontal: 15),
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
																															IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		margin: const EdgeInsets.only( bottom: 15, left: 15),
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
																																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/cmc1ejfw_expires_30_days.png",
																																							fit: BoxFit.fill,
																																						)
																																					)
																																				),
																																				IntrinsicWidth(
																																					child: IntrinsicHeight(
																																						child: Container(
																																							margin: const EdgeInsets.only( right: 8),
																																							child: Column(
																																								crossAxisAlignment: CrossAxisAlignment.start,
																																								children: [
																																									Container(
																																										margin: const EdgeInsets.only( bottom: 5),
																																										child: Text(
																																											"Cahaya Pendidikan",
																																											style: TextStyle(
																																												color: Color(0xFF535861),
																																												fontSize: 14,
																																												fontWeight: FontWeight.bold,
																																											),
																																										),
																																									),
																																									Container(
																																										margin: const EdgeInsets.only( right: 48),
																																										child: Text(
																																											"8 Februari 2026",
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
																																				),
																																				Container(
																																					width: 19,
																																					height: 19,
																																					child: Image.network(
																																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/f4x4myg9_expires_30_days.png",
																																						fit: BoxFit.fill,
																																					)
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																															Container(
																																margin: const EdgeInsets.only( bottom: 5, left: 15),
																																child: Text(
																																	"Pencairan Dana Rp114.161.500",
																																	style: TextStyle(
																																		color: Color(0xFF535861),
																																		fontSize: 14,
																																		fontWeight: FontWeight.bold,
																																	),
																																),
																															),
																															Container(
																																margin: const EdgeInsets.only( bottom: 15, left: 15),
																																width: double.infinity,
																																child: Text(
																																	"Ke rekening Bank Syariah Mandiri (BSI) *** ** ** 0884 a.n. Cahaya Pendidikan",
																																	style: TextStyle(
																																		color: Color(0xFF717680),
																																		fontSize: 12,
																																	),
																																),
																															),
																															Container(
																																margin: const EdgeInsets.only( left: 15),
																																width: double.infinity,
																																child: Text(
																																	"Dana yang terkumpul akan digunakan untuk pembangunan dan perbaikan fasilitas sekolah di wilayah pedalaman, termasuk renovasi ruang kelas dan penyediaan sarana belajar agar anak-anak dapat belajar dengan lebih layak dan aman. Penyaluran bantuan dilakukan oleh Cahaya Pendidikan bersama mitra lokal berdasarkan hasil asesmen kebutuhan, pada periode Desember 2025 – Januari 2026.",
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
																												padding: const EdgeInsets.only( top: 13, left: 15, right: 15),
																												transform: Matrix4.translationValues(15, -147, 0),
																												width: double.infinity,
																												child: Column(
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
																																padding: const EdgeInsets.symmetric(vertical: 12),
																																margin: const EdgeInsets.only( bottom: 78),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		IntrinsicWidth(
																																			child: IntrinsicHeight(
																																				child: Container(
																																					margin: const EdgeInsets.only( bottom: 1, left: 15),
																																					child: Row(
																																						children: [
																																							Container(
																																								margin: const EdgeInsets.only( right: 115),
																																								child: Text(
																																									"Rp114.161.500",
																																									style: TextStyle(
																																										color: Color(0xFF535861),
																																										fontSize: 14,
																																										fontWeight: FontWeight.bold,
																																									),
																																								),
																																							),
																																							Text(
																																								"1 kali",
																																								style: TextStyle(
																																									color: Color(0xFF535861),
																																									fontSize: 14,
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
																																				margin: const EdgeInsets.only( bottom: 15, left: 15, right: 15),
																																				width: double.infinity,
																																				child: Row(
																																					mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																					children: [
																																						Text(
																																							"Dana sudah dicairkan",
																																							style: TextStyle(
																																								color: Color(0xFF535861),
																																								fontSize: 12,
																																							),
																																						),
																																						Text(
																																							"Pencairan dana",
																																							style: TextStyle(
																																								color: Color(0xFF535861),
																																								fontSize: 12,
																																							),
																																						),
																																					]
																																				),
																																			),
																																		),
																																		Container(
																																			color: Color(0xFFD5D7DA),
																																			margin: const EdgeInsets.only( bottom: 9, left: 15, right: 15),
																																			height: 1,
																																			width: double.infinity,
																																			child: SizedBox(),
																																		),
																																		IntrinsicHeight(
																																			child: Container(
																																				width: double.infinity,
																																				child: Column(
																																					children: [
																																						IntrinsicWidth(
																																							child: IntrinsicHeight(
																																								child: Row(
																																									children: [
																																										Container(
																																											margin: const EdgeInsets.only( right: 2),
																																											child: Text(
																																												"Lihat informasi pengunaan dana",
																																												style: TextStyle(
																																													color: Color(0xFF53B1FD),
																																													fontSize: 12,
																																													fontWeight: FontWeight.bold,
																																												),
																																											),
																																										),
																																										Container(
																																											width: 30,
																																											height: 30,
																																											child: Image.network(
																																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/j8abwm54_expires_30_days.png",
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