import 'package:flutter/material.dart';
class DAFTAR1 extends StatefulWidget {
	const DAFTAR1({super.key});
	@override
	DAFTAR1State createState() => DAFTAR1State();
}
class DAFTAR1State extends State<DAFTAR1> {
	String textField1 = '';
	String textField2 = '';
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
															padding: const EdgeInsets.only( top: 70),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 28),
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
																									padding: const EdgeInsets.only( top: 30, left: 34, right: 34),
																									width: double.infinity,
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											Container(
																												margin: const EdgeInsets.only( bottom: 92),
																												width: double.infinity,
																												child: Text(
																													"Dari Tanganmu Tumbuh Senyum Mereka dengan Bantu Kita",
																													style: TextStyle(
																														color: Color(0xFFFAFAFA),
																														fontSize: 16,
																													),
																													textAlign: TextAlign.center,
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
																								padding: const EdgeInsets.only( top: 11, bottom: 11, right: 15),
																								transform: Matrix4.translationValues(0, -70, 0),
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
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/jnpnauh2_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																		Container(
																																			margin: const EdgeInsets.only( right: 7),
																																			width: 15,
																																			height: 14,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/xb7umqiv_expires_30_days.png",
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
																																									"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/12hrxpm8_expires_30_days.png",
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
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/bbxrqpkh_expires_30_days.png",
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
																													margin: const EdgeInsets.only( left: 12),
																													child: Row(
																														children: [
																															Container(
																																margin: const EdgeInsets.only( right: 5),
																																width: 25,
																																height: 25,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/40itj95b_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																															Text(
																																"Daftar",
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
																			alignment: Alignment.center,
																			decoration: BoxDecoration(
																				border: Border.all(
																					color: Color(0xFFA4A7AE),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0xFFF5F5F5),
																			),
																			margin: const EdgeInsets.only( bottom: 10, left: 30, right: 30),
																			width: double.infinity,
																			child: TextField(
																				style: TextStyle(
																					color: Color(0xFFA4A7AE),
																					fontSize: 14,
																				),
																				onChanged: (value) { 
																					setState(() { textField1 = value; });
																				},
																				decoration: InputDecoration(
																					hintText: "Nomor Ponsel atau Email",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 11, bottom: 11, left: 10, right: 10),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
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
																			margin: const EdgeInsets.only( bottom: 15, left: 30, right: 30),
																			width: double.infinity,
																			child: TextField(
																				style: TextStyle(
																					color: Color(0xFFA4A7AE),
																					fontSize: 14,
																				),
																				onChanged: (value) { 
																					setState(() { textField2 = value; });
																				},
																				decoration: InputDecoration(
																					hintText: "Nama Lengkap",
																					isDense: true,
																					contentPadding: const EdgeInsets.only( top: 12, bottom: 12, left: 10, right: 10),
																					border: InputBorder.none,
																					focusedBorder: InputBorder.none,
																					filled: false,
																				),
																			),
																		),
																	),
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(5),
																					color: Color(0xFFD1E9FF),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 8),
																				margin: const EdgeInsets.only( bottom: 10, left: 30, right: 30),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Daftar",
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
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 15),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 8),
																							child: Text(
																								"Sudah punya akun? ",
																								style: TextStyle(
																									color: Color(0xFFA4A7AE),
																									fontSize: 16,
																								),
																							),
																						),
																						Text(
																							"Masuk",
																							style: TextStyle(
																								color: Color(0xFF53B1FD),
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
																			margin: const EdgeInsets.only( bottom: 20, left: 30, right: 30),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Expanded(
																						child: Container(
																							color: Color(0xFFA4A7AE),
																							margin: const EdgeInsets.only( right: 11),
																							height: 1,
																							width: double.infinity,
																							child: SizedBox(),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 14),
																						child: Text(
																							"atau",
																							style: TextStyle(
																								color: Color(0xFFA4A7AE),
																								fontSize: 16,
																							),
																						),
																					),
																					Expanded(
																						child: Container(
																							color: Color(0xFFA4A7AE),
																							height: 1,
																							width: double.infinity,
																							child: SizedBox(),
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
																				color: Color(0xFFFAFAFA),
																			),
																			padding: const EdgeInsets.symmetric(vertical: 8),
																			margin: const EdgeInsets.only( bottom: 15, left: 30, right: 30),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 20),
																						width: 40,
																						height: 20,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/6q6ml39w_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Masuk dengan Google",
																						style: TextStyle(
																							color: Color(0xFFA4A7AE),
																							fontSize: 16,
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
																				color: Color(0xFFFAFAFA),
																			),
																			padding: const EdgeInsets.only( top: 8, bottom: 8, left: 10, right: 10),
																			margin: const EdgeInsets.only( bottom: 15, left: 30, right: 30),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 20),
																						width: 20,
																						height: 20,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/xdjis4bf_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Masuk dengan Facebook",
																						style: TextStyle(
																							color: Color(0xFFA4A7AE),
																							fontSize: 16,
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
																				color: Color(0xFFFAFAFA),
																			),
																			padding: const EdgeInsets.all(5),
																			margin: const EdgeInsets.only( bottom: 48, left: 30, right: 30),
																			width: double.infinity,
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 30),
																						width: 30,
																						height: 30,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/xexn8hes_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Masuk dengan Apple",
																						style: TextStyle(
																							color: Color(0xFFA4A7AE),
																							fontSize: 16,
																						),
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 48, left: 36, right: 36),
																		width: double.infinity,
																		child: Text(
																			"Dengan mendaftar, anda menyetujui Ketentuan Layanan dan Kebijakan Privasi",
																			style: TextStyle(
																				color: Color(0xFFA4A7AE),
																				fontSize: 12,
																			),
																			textAlign: TextAlign.center,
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