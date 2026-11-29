import 'package:flutter/material.dart';
class CARIKOMUNITASATAUPESAN extends StatefulWidget {
	const CARIKOMUNITASATAUPESAN({super.key});
	@override
	CARIKOMUNITASATAUPESANState createState() => CARIKOMUNITASATAUPESANState();
}
class CARIKOMUNITASATAUPESANState extends State<CARIKOMUNITASATAUPESAN> {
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
															margin: const EdgeInsets.only( bottom: 13),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 11),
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/gowjywv8_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ilsz5xns_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/zzxv9h2k_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/x68phr63_expires_30_days.png",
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
																			margin: const EdgeInsets.only( bottom: 15),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 5),
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/2xj0jdng_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Pencarian Komunitas atau Pesan",
																						style: TextStyle(
																							color: Color(0xFFF5F5F5),
																							fontSize: 14,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Expanded(
																						child: Container(
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Container(
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/t0mvjkkv_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0xFFFDFDFD),
																			),
																			padding: const EdgeInsets.only( left: 6, right: 6),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 6),
																						width: 20,
																						height: 20,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/bc98isa8_expires_30_days.png",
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
																										hintText: "Cari Komunitas atau Pesan",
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
																]
															),
														),
													),
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 13, left: 15),
																child: Row(
																	children: [
																		Container(
																			margin: const EdgeInsets.only( right: 5),
																			width: 35,
																			height: 35,
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4encjouc_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		),
																		Text(
																			"Buat Komunitas Baru",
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
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 15),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 15, left: 15),
														child: Text(
															"A",
															style: TextStyle(
																color: Color(0xFF181D27),
																fontSize: 16,
																fontWeight: FontWeight.bold,
															),
														),
													),
													IntrinsicWidth(
														child: IntrinsicHeight(
															child: Container(
																margin: const EdgeInsets.only( bottom: 18, left: 15),
																child: Row(
																	children: [
																		Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(200),
																			),
																			margin: const EdgeInsets.only( right: 10),
																			width: 35,
																			height: 35,
																			child: ClipRRect(
																				borderRadius: BorderRadius.circular(200),
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/fd9lncxp_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			)
																		),
																		Text(
																			"Aksi Peduli",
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
																margin: const EdgeInsets.only( bottom: 18, left: 15),
																child: Row(
																	children: [
																		Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(200),
																			),
																			margin: const EdgeInsets.only( right: 10),
																			width: 35,
																			height: 35,
																			child: ClipRRect(
																				borderRadius: BorderRadius.circular(200),
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/d4q82i7f_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			)
																		),
																		Text(
																			"Amanah Nusantara",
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
																margin: const EdgeInsets.only( bottom: 18, left: 15),
																child: Row(
																	children: [
																		Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(200),
																			),
																			margin: const EdgeInsets.only( right: 10),
																			width: 35,
																			height: 35,
																			child: ClipRRect(
																				borderRadius: BorderRadius.circular(200),
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/yp6txo4i_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			)
																		),
																		Text(
																			"Anugerah Peduli",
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
																margin: const EdgeInsets.only( bottom: 18, left: 15),
																child: Row(
																	children: [
																		Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(200),
																			),
																			margin: const EdgeInsets.only( right: 10),
																			width: 35,
																			height: 35,
																			child: ClipRRect(
																				borderRadius: BorderRadius.circular(200),
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/61xsjrev_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			)
																		),
																		Text(
																			"Asa Bersama",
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
																margin: const EdgeInsets.only( bottom: 18, left: 15),
																child: Row(
																	children: [
																		Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(200),
																			),
																			margin: const EdgeInsets.only( right: 10),
																			width: 35,
																			height: 35,
																			child: ClipRRect(
																				borderRadius: BorderRadius.circular(200),
																				child: Image.network(
																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/rzfl640f_expires_30_days.png",
																					fit: BoxFit.fill,
																				)
																			)
																		),
																		Text(
																			"Atma Relawan",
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
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 227),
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