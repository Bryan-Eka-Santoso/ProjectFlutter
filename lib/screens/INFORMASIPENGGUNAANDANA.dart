import 'package:flutter/material.dart';
class INFORMASIPENGGUNAANDANA extends StatefulWidget {
	const INFORMASIPENGGUNAANDANA({super.key});
	@override
	INFORMASIPENGGUNAANDANAState createState() => INFORMASIPENGGUNAANDANAState();
}
class INFORMASIPENGGUNAANDANAState extends State<INFORMASIPENGGUNAANDANA> {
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
																			margin: const EdgeInsets.only( bottom: 14),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							color: Color(0xFF53B1FD),
																							padding: const EdgeInsets.only( top: 11, bottom: 11, right: 15),
																							margin: const EdgeInsets.only( bottom: 95),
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
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/59gmpdt2_expires_30_days.png",
																																			fit: BoxFit.fill,
																																		)
																																	),
																																	Container(
																																		margin: const EdgeInsets.only( right: 7),
																																		width: 15,
																																		height: 14,
																																		child: Image.network(
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/3wtl4uso_expires_30_days.png",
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
																																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ppstpqdv_expires_30_days.png",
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
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/mc3561hf_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ix4a9fus_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														),
																														Text(
																															"Informasi Penggunaan Dana",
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
																													padding: const EdgeInsets.only( top: 15, bottom: 15, right: 15),
																													width: double.infinity,
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																margin: const EdgeInsets.only( bottom: 15, left: 15),
																																child: Text(
																																	"Total transaksi sampai saat ini",
																																	style: TextStyle(
																																		color: Color(0xFF535861),
																																		fontSize: 14,
																																		fontWeight: FontWeight.bold,
																																	),
																																),
																															),
																															IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( bottom: 5, left: 15),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																		children: [
																																			Text(
																																				"Jumlah donasi",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
																																				),
																																			),
																																			Text(
																																				"11.234 transaksi",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( bottom: 5, left: 15),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																		children: [
																																			Text(
																																				"Jumlah donatur",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
																																				),
																																			),
																																			Text(
																																				"11.198 transaksi",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( bottom: 22, left: 15),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																		children: [
																																			Text(
																																				"Dana terkumpul",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
																																				),
																																			),
																																			Text(
																																				"Rp120.170.000",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															Container(
																																margin: const EdgeInsets.only( bottom: 15, left: 15),
																																child: Text(
																																	"Rincian dana terkumpul",
																																	style: TextStyle(
																																		color: Color(0xFF535861),
																																		fontSize: 14,
																																		fontWeight: FontWeight.bold,
																																	),
																																),
																															),
																															IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( bottom: 15, left: 15),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																		children: [
																																			Text(
																																				"Biaya aplikasi",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
																																				),
																																			),
																																			Text(
																																				"Rp6.008.500",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																															Container(
																																color: Color(0xFFD5D7DA),
																																margin: const EdgeInsets.only( bottom: 15, left: 15),
																																height: 1,
																																width: double.infinity,
																																child: SizedBox(),
																															),
																															IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( left: 15),
																																	width: double.infinity,
																																	child: Row(
																																		mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																		children: [
																																			Text(
																																				"Dana dapat dicairkan",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
																																				),
																																			),
																																			Text(
																																				"Rp114.161.500",
																																				style: TextStyle(
																																					color: Color(0xFF717680),
																																					fontSize: 12,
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
																												transform: Matrix4.translationValues(15, -98, 0),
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
																																padding: const EdgeInsets.only( top: 15, bottom: 15, right: 15),
																																margin: const EdgeInsets.only( bottom: 127),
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
																																								margin: const EdgeInsets.only( right: 78),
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
																																								"Rp0",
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
																																				margin: const EdgeInsets.only( left: 15),
																																				width: double.infinity,
																																				child: Row(
																																					children: [
																																						Expanded(
																																							child: Container(
																																								margin: const EdgeInsets.only( right: 37),
																																								width: double.infinity,
																																								child: Text(
																																									"Dana sudah dicairkan",
																																									style: TextStyle(
																																										color: Color(0xFF535861),
																																										fontSize: 12,
																																									),
																																								),
																																							),
																																						),
																																						Expanded(
																																							child: Container(
																																								width: double.infinity,
																																								child: Text(
																																									"Dana belum Dicairkan",
																																									style: TextStyle(
																																										color: Color(0xFF535861),
																																										fontSize: 12,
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
																	IntrinsicHeight(
																		child: Container(
																			decoration: BoxDecoration(
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0xFF53B1FD),
																			),
																			padding: const EdgeInsets.only( top: 1),
																			margin: const EdgeInsets.only( bottom: 318, left: 15, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					InkWell(
																						onTap: () { print('Pressed'); },
																						child: IntrinsicHeight(
																							child: Container(
																								decoration: BoxDecoration(
																									borderRadius: BorderRadius.circular(5),
																									color: Color(0xFF53B1FD),
																								),
																								padding: const EdgeInsets.symmetric(vertical: 8),
																								width: double.infinity,
																								child: Column(
																									children: [
																										Text(
																											"Tutup",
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