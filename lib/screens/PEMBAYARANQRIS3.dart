import 'package:flutter/material.dart';
class PEMBAYARANQRIS3 extends StatefulWidget {
	const PEMBAYARANQRIS3({super.key});
	@override
	PEMBAYARANQRIS3State createState() => PEMBAYARANQRIS3State();
}
class PEMBAYARANQRIS3State extends State<PEMBAYARANQRIS3> {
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
											padding: const EdgeInsets.only( bottom: 50),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															color: Color(0xFF53B1FD),
															padding: const EdgeInsets.only( top: 11, bottom: 11, right: 15),
															margin: const EdgeInsets.only( bottom: 30),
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/pxp17oir_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/n9kqxllv_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/9lcft2wf_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/d7dlpkn4_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ymyzbvog_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Pembayaran Donasi",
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
															margin: const EdgeInsets.only( bottom: 30),
															width: double.infinity,
															child: Column(
																children: [
																	Container(
																		width: 130,
																		height: 130,
																		child: Image.network(
																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/vazin6n6_expires_30_days.png",
																			fit: BoxFit.fill,
																		)
																	),
																]
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 5),
															width: double.infinity,
															child: Column(
																children: [
																	Text(
																		"Terima Kasih",
																		style: TextStyle(
																			color: Color(0xFF535861),
																			fontSize: 24,
																			fontWeight: FontWeight.bold,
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
															child: Column(
																children: [
																	Container(
																		width: 255,
																		child: Text(
																			"Pembayaran Berhasil\nDonasi Anda akan segera disalurkan",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 14,
																			),
																			textAlign: TextAlign.center,
																		),
																	),
																]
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
															margin: const EdgeInsets.only( bottom: 20, left: 20, right: 20),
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
																	hintText: "ID Donasi #236062222Tanggal : 07 Februari 2026 (09:30)Metode Pembayaran : QRISStatus : Berhasil",
																	isDense: true,
																	contentPadding: const EdgeInsets.all(15),
																	border: InputBorder.none,
																	focusedBorder: InputBorder.none,
																	filled: false,
																),
															),
														),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 20, left: 20, right: 40),
															width: double.infinity,
															child: Row(
																children: [
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( right: 15),
																				width: double.infinity,
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(5),
																					image: DecorationImage(
																						image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/5pys2gr3_expires_30_days.png"),
																						fit: BoxFit.fill
																					),
																				),
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 40),
																							width: 25,
																							height: 25,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/2vm7rplc_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Container(
																							width: 25,
																							height: 25,
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/0d30uyvw_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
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
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									margin: const EdgeInsets.only( bottom: 5),
																									child: Row(
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 7),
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
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/z20zu6yg_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																										]
																									),
																								),
																							),
																						),
																						Container(
																							margin: const EdgeInsets.only( bottom: 15),
																							width: double.infinity,
																							child: Text(
																								"Bersama Hadirkan Harapan di Ruang Kelas",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 12,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									decoration: BoxDecoration(
																										borderRadius: BorderRadius.circular(3),
																										color: Color(0xFFFD853A),
																									),
																									padding: const EdgeInsets.only( top: 2, bottom: 2, left: 21, right: 21),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Text(
																												"Donasi lagi",
																												style: TextStyle(
																													color: Color(0xFFFAFAFA),
																													fontSize: 10,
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
																	),
																]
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
													InkWell(
														onTap: () { print('Pressed'); },
														child: IntrinsicHeight(
															child: Container(
																decoration: BoxDecoration(
																	borderRadius: BorderRadius.circular(5),
																	color: Color(0xFF53B1FD),
																),
																padding: const EdgeInsets.symmetric(vertical: 8),
																margin: const EdgeInsets.only( bottom: 34, left: 30, right: 30),
																width: double.infinity,
																child: Column(
																	children: [
																		Text(
																			"Kembali ke Halaman Donasi",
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
													Container(
														margin: const EdgeInsets.symmetric(horizontal: 47),
														width: double.infinity,
														child: Text(
															"Mengalami masalah pembayaran, laporkan kepada pihak aplikasi. Laporkan Masalah Pembayaran",
															style: TextStyle(
																color: Color(0xFFA4A7AE),
																fontSize: 12,
															),
															textAlign: TextAlign.center,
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