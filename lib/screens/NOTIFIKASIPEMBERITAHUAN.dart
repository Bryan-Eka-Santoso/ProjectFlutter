import 'package:flutter/material.dart';
class NOTIFIKASIPEMBERITAHUAN extends StatefulWidget {
	const NOTIFIKASIPEMBERITAHUAN({super.key});
	@override
	NOTIFIKASIPEMBERITAHUANState createState() => NOTIFIKASIPEMBERITAHUANState();
}
class NOTIFIKASIPEMBERITAHUANState extends State<NOTIFIKASIPEMBERITAHUAN> {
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/5p955348_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/kfjwfwqk_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/bixe4aer_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/txmf6ree_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/01fqk2a6_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Notifikasi",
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
															margin: const EdgeInsets.only( bottom: 20),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				color: Color(0xFFE9EAEB),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Pemberitahuan",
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
																				color: Color(0xFFFAFAFA),
																				padding: const EdgeInsets.symmetric(vertical: 14),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Pengunguman",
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
															padding: const EdgeInsets.symmetric(vertical: 3),
															margin: const EdgeInsets.only( bottom: 10, left: 20, right: 20),
															width: double.infinity,
															child: Row(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Expanded(
																		child: Container(
																			margin: const EdgeInsets.only( right: 48),
																			width: double.infinity,
																			child: Text(
																				"Kebutuhan Mendesak di Panti Terdekat",
																				style: TextStyle(
																					color: Color(0xFF535861),
																					fontSize: 16,
																					fontWeight: FontWeight.bold,
																				),
																			),
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/88dpav6f_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 20, left: 20, right: 35),
														width: double.infinity,
														child: Text(
															"Panti asuhan terdekat dari lokasimu saat ini membutuhkan bantuan untuk memenuhi kebutuhan dasar anak-anak. Yuk, bantu sesuai kemampuanmu dan jadilah bagian dari kebaikan hari ini.",
															style: TextStyle(
																color: Color(0xFF717680),
																fontSize: 14,
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 20),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 7, left: 20, right: 20),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Donasimu Berhasil",
																		style: TextStyle(
																			color: Color(0xFF535861),
																			fontSize: 16,
																			fontWeight: FontWeight.bold,
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/kyen78rb_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 20, left: 20, right: 48),
														width: double.infinity,
														child: Text(
															"Terima kasih, donasimu telah kami terima dan akan segera disalurkan kepada penerima manfaat.",
															style: TextStyle(
																color: Color(0xFF717680),
																fontSize: 14,
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 20),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 7, left: 20, right: 20),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Bantuanmu Telah Tersalurkan",
																		style: TextStyle(
																			color: Color(0xFF535861),
																			fontSize: 16,
																			fontWeight: FontWeight.bold,
																		),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Stack(
																				clipBehavior: Clip.none,
																				children: [
																					Column(
																						children: [
																							Container(
																								width: 30,
																								height: 30,
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/8kga79xm_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							),
																						]
																					),
																					Positioned(
																						top: 0,
																						bottom: 0,
																						left: 0,
																						right: 0,
																						child: Container(
																							transform: Matrix4.translationValues(1, 0, 0),
																							width: double.infinity,
																							height: double.infinity,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/iy894l5c_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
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
														margin: const EdgeInsets.only( bottom: 20, left: 20, right: 20),
														width: double.infinity,
														child: Text(
															"Kabar baik, donasimu telah tersalurkan dan memberikan manfaat bagi penerima. Terima kasih atas kebaikanmu.",
															style: TextStyle(
																color: Color(0xFF717680),
																fontSize: 14,
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 20),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 7, left: 20, right: 20),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Bantuanmu Sedang Disalurkan",
																		style: TextStyle(
																			color: Color(0xFF535861),
																			fontSize: 16,
																			fontWeight: FontWeight.bold,
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/jwll7xl6_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 20, left: 20, right: 31),
														width: double.infinity,
														child: Text(
															"Donasimu saat ini sedang dalam proses penyaluran ke lokasi penerima. Terima kasih telah menjadi bagian dari kebaikan ini.",
															style: TextStyle(
																color: Color(0xFF717680),
																fontSize: 14,
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 43),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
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