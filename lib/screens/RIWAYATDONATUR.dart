import 'package:flutter/material.dart';
class RIWAYATDONATUR extends StatefulWidget {
	const RIWAYATDONATUR({super.key});
	@override
	RIWAYATDONATURState createState() => RIWAYATDONATURState();
}
class RIWAYATDONATURState extends State<RIWAYATDONATUR> {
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/21qvaqjn_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/za1cobjz_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/7wg8qk9x_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/0qjklgde_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/0mfoisnc_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Riwayat Donatur (11234)",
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
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 150),
																			margin: const EdgeInsets.only( bottom: 15),
																			width: double.infinity,
																			decoration: BoxDecoration(
																				image: DecorationImage(
																					image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/aiad46oo_expires_30_days.png"),
																					fit: BoxFit.fill
																				),
																			),
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.end,
																				children: [
																					Container(
																						width: 50,
																						height: 50,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/1ms56m6m_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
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
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(100),
																							),
																							margin: const EdgeInsets.only( right: 15),
																							width: 50,
																							height: 50,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(100),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/0ehqtfap_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
																							)
																						),
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													margin: const EdgeInsets.only( bottom: 5, right: 24),
																													child: Row(
																														children: [
																															Container(
																																margin: const EdgeInsets.only( right: 8),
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
																																width: 19,
																																height: 19,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/qp5h0qrc_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																														]
																													),
																												),
																											),
																										),
																										Text(
																											"Cahaya Pendidikan Terverifikasi",
																											style: TextStyle(
																												color: Color(0xFF717680),
																												fontSize: 12,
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
																	IntrinsicHeight(
																		child: Container(
																			color: Color(0xFFFAFAFA),
																			padding: const EdgeInsets.symmetric(vertical: 14),
																			margin: const EdgeInsets.only( bottom: 20),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.center,
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 3),
																						width: 15,
																						height: 15,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/bqhsjfc6_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Urutkan",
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
																					color: Color(0xFFA4A7AE),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0xFFF5F5F5),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 21),
																			margin: const EdgeInsets.only( bottom: 10, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(100),
																						),
																						margin: const EdgeInsets.only( left: 15, right: 10),
																						width: 50,
																						height: 50,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(100),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/k562mmo6_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 5, right: 88),
																										child: Text(
																											"Andi Pratama",
																											style: TextStyle(
																												color: Color(0xFF414651),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 5),
																										child: Text(
																											"Berdonasi sebesar Rp1.000.000",
																											style: TextStyle(
																												color: Color(0xFF717680),
																												fontSize: 12,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 104),
																										child: Text(
																											"25 Februari 2025",
																											style: TextStyle(
																												color: Color(0xFF717680),
																												fontSize: 10,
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
																					color: Color(0xFFA4A7AE),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0xFFF5F5F5),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 21),
																			margin: const EdgeInsets.only( bottom: 10, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(100),
																						),
																						margin: const EdgeInsets.only( left: 15, right: 10),
																						width: 50,
																						height: 50,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(100),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/7sak7ncd_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 5, right: 74),
																										child: Text(
																											"Nadira Alviana",
																											style: TextStyle(
																												color: Color(0xFF414651),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 5),
																										child: Text(
																											"Berdonasi sebesar Rp900.000",
																											style: TextStyle(
																												color: Color(0xFF717680),
																												fontSize: 12,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 97),
																										child: Text(
																											"24 Februari 2025",
																											style: TextStyle(
																												color: Color(0xFF717680),
																												fontSize: 10,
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
																					color: Color(0xFFA4A7AE),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0xFFF5F5F5),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 21),
																			margin: const EdgeInsets.only( bottom: 10, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(100),
																						),
																						margin: const EdgeInsets.only( left: 15, right: 10),
																						width: 50,
																						height: 50,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(100),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/x1w7z1oo_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									Container(
																										margin: const EdgeInsets.only( bottom: 5, right: 61),
																										child: Text(
																											"Rizky Ramadhan",
																											style: TextStyle(
																												color: Color(0xFF414651),
																												fontSize: 14,
																												fontWeight: FontWeight.bold,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( bottom: 5),
																										child: Text(
																											"Berdonasi sebesar Rp800.000",
																											style: TextStyle(
																												color: Color(0xFF717680),
																												fontSize: 12,
																											),
																										),
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 97),
																										child: Text(
																											"23 Februari 2025",
																											style: TextStyle(
																												color: Color(0xFF717680),
																												fontSize: 10,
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
																					color: Color(0xFFA4A7AE),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0xFFF5F5F5),
																			),
																			margin: const EdgeInsets.symmetric(horizontal: 20),
																			width: double.infinity,
																			child: Stack(
																				clipBehavior: Clip.none,
																				children: [
																					Padding(
																						padding: const EdgeInsets.only( top: 21),
																						child: Column(
																							children: [
																								IntrinsicWidth(
																									child: IntrinsicHeight(
																										child: Column(
																											crossAxisAlignment: CrossAxisAlignment.start,
																											children: [
																												Container(
																													margin: const EdgeInsets.only( bottom: 5, left: 15),
																													child: Text(
																														"Orang Baik",
																														style: TextStyle(
																															color: Color(0xFF414651),
																															fontSize: 14,
																															fontWeight: FontWeight.bold,
																														),
																													),
																												),
																												Container(
																													margin: const EdgeInsets.only( left: 15),
																													child: Text(
																														"Berdonasi sebesar Rp700.000",
																														style: TextStyle(
																															color: Color(0xFF717680),
																															fontSize: 12,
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
																							]
																						),
																					),
																					Positioned(
																						bottom: 0,
																						left: 15,
																						width: 50,
																						height: 20,
																						child: Container(
																							decoration: BoxDecoration(
																								borderRadius: BorderRadius.circular(100),
																							),
																							width: 50,
																							height: 20,
																							child: ClipRRect(
																								borderRadius: BorderRadius.circular(100),
																								child: Image.network(
																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ftlivlce_expires_30_days.png",
																									fit: BoxFit.fill,
																								)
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