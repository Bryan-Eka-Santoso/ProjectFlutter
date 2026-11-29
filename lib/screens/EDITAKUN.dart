import 'package:flutter/material.dart';
class EDITAKUN extends StatefulWidget {
	const EDITAKUN({super.key});
	@override
	EDITAKUNState createState() => EDITAKUNState();
}
class EDITAKUNState extends State<EDITAKUN> {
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/oi6ucbin_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/95cykul5_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/odg7dj6b_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4jqtwlcz_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/cpx7aky4_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Edit Informasi Akun",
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
															margin: const EdgeInsets.only( bottom: 10),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(200),
																		),
																		width: 70,
																		height: 70,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(200),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/zrwovbxf_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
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
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 5),
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/wne24upz_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Edit Foto Profil",
																						style: TextStyle(
																							color: Color(0xFF53B1FD),
																							fontSize: 14,
																							fontWeight: FontWeight.bold,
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
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 15),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 15, left: 15),
														child: Text(
															"Data Diri",
															style: TextStyle(
																color: Color(0xFF535861),
																fontSize: 16,
																fontWeight: FontWeight.bold,
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															alignment: Alignment.center,
															decoration: BoxDecoration(
																border: Border.all(
																	color: Color(0xFFA4A7AE),
																	width: 1,
																),
																borderRadius: BorderRadius.circular(5),
																color: Color(0xFFF5F5F5),
															),
															margin: const EdgeInsets.only( bottom: 30, left: 15, right: 15),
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
																	hintText: "Privasi datamu kami jaga dan hanya dapat diakses olehmu, Bantu Kita tidak akan membagikannya kepada pihak mana pun. Selengkapnya",
																	isDense: true,
																	contentPadding: const EdgeInsets.all(10),
																	border: InputBorder.none,
																	focusedBorder: InputBorder.none,
																	filled: false,
																),
															),
														),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 3, left: 15),
														child: Text(
															"Nama Lengkap (sesuai KTP)",
															style: TextStyle(
																color: Color(0xFFA4A7AE),
																fontSize: 12,
															),
														),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 15, left: 15),
														child: Text(
															"Bryan Eka Santoso",
															style: TextStyle(
																color: Color(0xFF535861),
																fontSize: 16,
																fontWeight: FontWeight.bold,
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 15, left: 15, right: 15),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 3, left: 15),
														child: Text(
															"NIK (Nomor Induk Kependudukan)",
															style: TextStyle(
																color: Color(0xFFA4A7AE),
																fontSize: 12,
															),
														),
													),
													Container(
														margin: const EdgeInsets.only( bottom: 15, left: 15),
														child: Text(
															"1234561234561122",
															style: TextStyle(
																color: Color(0xFF535861),
																fontSize: 16,
																fontWeight: FontWeight.bold,
															),
														),
													),
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 15, left: 15, right: 15),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 15, left: 15, right: 15),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( right: 20),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Text(
																							"Tempat Lahir",
																							style: TextStyle(
																								color: Color(0xFFA4A7AE),
																								fontSize: 12,
																							),
																						),
																						IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 12),
																								width: double.infinity,
																								child: Row(
																									mainAxisAlignment: MainAxisAlignment.spaceBetween,
																									children: [
																										Text(
																											"Sidoarjo",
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/260n7i27_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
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
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 3),
																							child: Text(
																								"Tanggal Lahir",
																								style: TextStyle(
																									color: Color(0xFFA4A7AE),
																									fontSize: 12,
																								),
																							),
																						),
																						IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 15),
																								width: double.infinity,
																								child: Row(
																									mainAxisAlignment: MainAxisAlignment.spaceBetween,
																									children: [
																										Text(
																											"25/10/2005",
																											style: TextStyle(
																												color: Color(0xFF535861),
																												fontSize: 16,
																												fontWeight: FontWeight.bold,
																											),
																										),
																										Container(
																											width: 20,
																											height: 20,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/x1mnqsq2_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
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
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Text(
																		"Jenis Kelamin",
																		style: TextStyle(
																			color: Color(0xFFA4A7AE),
																			fontSize: 12,
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 12),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"Laki-Laki",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/jvgq3xbq_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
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
													InkWell(
														onTap: () { print('Pressed'); },
														child: IntrinsicHeight(
															child: Container(
																decoration: BoxDecoration(
																	borderRadius: BorderRadius.circular(5),
																	color: Color(0xFF53B1FD),
																),
																padding: const EdgeInsets.symmetric(vertical: 8),
																margin: const EdgeInsets.only( bottom: 61, left: 15, right: 15),
																width: double.infinity,
																child: Column(
																	children: [
																		Text(
																			"Simpan",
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