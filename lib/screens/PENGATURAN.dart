import 'package:flutter/material.dart';
class PENGATURAN extends StatefulWidget {
	const PENGATURAN({super.key});
	@override
	PENGATURANState createState() => PENGATURANState();
}
class PENGATURANState extends State<PENGATURAN> {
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
															margin: const EdgeInsets.only( bottom: 15),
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/k5lnps3d_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/bd5udvmo_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/lux5p8bp_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/lrf4q2zw_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/jh607puv_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Pengaturan",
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
															margin: const EdgeInsets.only( bottom: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		margin: const EdgeInsets.only( bottom: 5, left: 15),
																		child: Text(
																			"Tampilan",
																			style: TextStyle(
																				color: Color(0xFF535861),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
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
																						"Mode",
																						style: TextStyle(
																							color: Color(0xFF535861),
																							fontSize: 16,
																						),
																					),
																					Text(
																						"Terang",
																						style: TextStyle(
																							color: Color(0xFF535861),
																							fontSize: 16,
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
													Container(
														margin: const EdgeInsets.only( bottom: 2, left: 15),
														child: Text(
															"Donasi",
															style: TextStyle(
																color: Color(0xFF535861),
																fontSize: 16,
																fontWeight: FontWeight.bold,
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 12, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Donasi sebagai Anonim",
																		style: TextStyle(
																			color: Color(0xFF535861),
																			fontSize: 16,
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/3v168joe_expires_30_days.png",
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
													Container(
														margin: const EdgeInsets.only( bottom: 2, left: 15),
														child: Text(
															"Pesan",
															style: TextStyle(
																color: Color(0xFF535861),
																fontSize: 16,
																fontWeight: FontWeight.bold,
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 12, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Pengguna yang diblokir",
																		style: TextStyle(
																			color: Color(0xFF535861),
																			fontSize: 16,
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/yhibq6hy_expires_30_days.png",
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
													Container(
														margin: const EdgeInsets.only( bottom: 2, left: 15),
														child: Text(
															"Akun",
															style: TextStyle(
																color: Color(0xFF535861),
																fontSize: 16,
																fontWeight: FontWeight.bold,
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 12, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																mainAxisAlignment: MainAxisAlignment.spaceBetween,
																children: [
																	Text(
																		"Keamanan Akun",
																		style: TextStyle(
																			color: Color(0xFF535861),
																			fontSize: 16,
																		),
																	),
																	Container(
																		width: 30,
																		height: 30,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/wnz29r7o_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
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
																	Container(
																		color: Color(0xFFD5D7DA),
																		margin: const EdgeInsets.only( bottom: 15),
																		height: 1,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 5, left: 15),
																		child: Text(
																			"Bahasa",
																			style: TextStyle(
																				color: Color(0xFF535861),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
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
																						"Bahasa yang Digunakan",
																						style: TextStyle(
																							color: Color(0xFF535861),
																							fontSize: 16,
																						),
																					),
																					Text(
																						"Indonesia",
																						style: TextStyle(
																							color: Color(0xFF535861),
																							fontSize: 16,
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
													Container(
														margin: const EdgeInsets.only( bottom: 15, left: 15),
														child: Text(
															"Hapus Akun",
															style: TextStyle(
																color: Color(0xFF535861),
																fontSize: 16,
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 248),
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