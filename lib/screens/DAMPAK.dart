import 'package:flutter/material.dart';
class DAMPAK extends StatefulWidget {
	const DAMPAK({super.key});
	@override
	DAMPAKState createState() => DAMPAKState();
}
class DAMPAKState extends State<DAMPAK> {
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
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			color: Color(0xFF53B1FD),
																			padding: const EdgeInsets.only( top: 13, bottom: 13, left: 15, right: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 17),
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/b8yxefim_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 7),
																														width: 15,
																														height: 14,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/1dxuty1o_expires_30_days.png",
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
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/o2un35jj_expires_30_days.png",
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ceuiwd8x_expires_30_days.png",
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
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												decoration: BoxDecoration(
																													borderRadius: BorderRadius.circular(5),
																													color: Color(0xFFFDFDFD),
																												),
																												padding: const EdgeInsets.only( left: 5, right: 5),
																												margin: const EdgeInsets.only( right: 15),
																												width: double.infinity,
																												child: Row(
																													children: [
																														Container(
																															margin: const EdgeInsets.only( right: 6),
																															width: 20,
																															height: 20,
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/23r8nq5l_expires_30_days.png",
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
																																			hintText: "Cari yang Membutuhkan",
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
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(100),
																														color: Color(0xFFFDFDFD),
																													),
																													padding: const EdgeInsets.all(6),
																													margin: const EdgeInsets.only( right: 5),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																width: 18,
																																height: 18,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/2m2uuqt8_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																														]
																													),
																												),
																											),
																										),
																									),
																									InkWell(
																										onTap: () { print('Pressed'); },
																										child: IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														borderRadius: BorderRadius.circular(100),
																														color: Color(0xFFFDFDFD),
																													),
																													padding: const EdgeInsets.all(6),
																													child: Column(
																														crossAxisAlignment: CrossAxisAlignment.start,
																														children: [
																															Container(
																																width: 18,
																																height: 18,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/wuebg119_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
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
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			width: double.infinity,
																			child: Stack(
																				clipBehavior: Clip.none,
																				children: [
																					Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							IntrinsicHeight(
																								child: Container(
																									padding: const EdgeInsets.only( bottom: 41),
																									width: double.infinity,
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											IntrinsicHeight(
																												child: Container(
																													margin: const EdgeInsets.only( bottom: 90),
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
																																			padding: const EdgeInsets.only( top: 7, left: 15, right: 15),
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
																																							padding: const EdgeInsets.symmetric(vertical: 15),
																																							margin: const EdgeInsets.only( bottom: 86),
																																							width: double.infinity,
																																							child: Column(
																																								crossAxisAlignment: CrossAxisAlignment.start,
																																								children: [
																																									Container(
																																										margin: const EdgeInsets.only( bottom: 5, left: 16),
																																										child: Text(
																																											"Halo, Bryan Eka Santoso!",
																																											style: TextStyle(
																																												color: Color(0xFF535861),
																																												fontSize: 12,
																																											),
																																										),
																																									),
																																									Container(
																																										margin: const EdgeInsets.only( bottom: 15, left: 16),
																																										width: double.infinity,
																																										child: Text(
																																											"110 kali kebaikan telah tersalurkan sejak 20 Januari 2020",
																																											style: TextStyle(
																																												color: Color(0xFF535861),
																																												fontSize: 10,
																																											),
																																										),
																																									),
																																									Container(
																																										color: Color(0xFFD5D7DA),
																																										margin: const EdgeInsets.only( bottom: 15, left: 16, right: 16),
																																										height: 1,
																																										width: double.infinity,
																																										child: SizedBox(),
																																									),
																																									IntrinsicHeight(
																																										child: Container(
																																											margin: const EdgeInsets.only( left: 15, right: 31),
																																											width: double.infinity,
																																											child: Row(
																																												mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																												children: [
																																													Text(
																																														"Total donasimu",
																																														style: TextStyle(
																																															color: Color(0xFF535861),
																																															fontSize: 12,
																																														),
																																													),
																																													IntrinsicWidth(
																																														child: IntrinsicHeight(
																																															child: Row(
																																																children: [
																																																	Container(
																																																		margin: const EdgeInsets.only( right: 7),
																																																		child: Text(
																																																			"Rp**********",
																																																			style: TextStyle(
																																																				color: Color(0xFF0A0D12),
																																																				fontSize: 12,
																																																				fontWeight: FontWeight.bold,
																																																			),
																																																		),
																																																	),
																																																	Container(
																																																		width: 1,
																																																		height: 14,
																																																		child: Image.network(
																																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/eccyla8f_expires_30_days.png",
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
																																]
																															),
																															Positioned(
																																bottom: 0,
																																left: 15,
																																right: 15,
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			border: Border.all(
																																				color: Color(0xFF53B1FD),
																																				width: 1,
																																			),
																																			borderRadius: BorderRadius.circular(5),
																																			color: Color(0xFFFAFAFA),
																																		),
																																		padding: const EdgeInsets.only( top: 16, left: 45, right: 45),
																																		transform: Matrix4.translationValues(0, 70, 0),
																																		width: double.infinity,
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				IntrinsicHeight(
																																					child: Container(
																																						margin: const EdgeInsets.only( bottom: 40),
																																						width: double.infinity,
																																						child: Row(
																																							mainAxisAlignment: MainAxisAlignment.spaceBetween,
																																							children: [
																																								IntrinsicWidth(
																																									child: IntrinsicHeight(
																																										child: Stack(
																																											clipBehavior: Clip.none,
																																											children: [
																																												Column(
																																													children: [
																																														Container(
																																															width: 80,
																																															height: 80,
																																															child: Image.network(
																																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4kbh710b_expires_30_days.png",
																																																fit: BoxFit.fill,
																																															)
																																														),
																																													]
																																												),
																																												Positioned(
																																													bottom: 0,
																																													left: 0,
																																													right: 0,
																																													height: 30,
																																													child: Container(
																																														transform: Matrix4.translationValues(20, 20, 0),
																																														child: Container(
																																															width: double.infinity,
																																															child: Text(
																																																"Total hari berdonasimu \n514 hari",
																																																style: TextStyle(
																																																	color: Color(0xFF535861),
																																																	fontSize: 10,
																																																),
																																																textAlign: TextAlign.center,
																																															),
																																														),
																																													),
																																												),
																																											]
																																										),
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
																																															width: 80,
																																															height: 80,
																																															child: Image.network(
																																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/9796ikl0_expires_30_days.png",
																																																fit: BoxFit.fill,
																																															)
																																														),
																																													]
																																												),
																																												Positioned(
																																													bottom: 0,
																																													left: 0,
																																													right: 0,
																																													height: 30,
																																													child: Container(
																																														transform: Matrix4.translationValues(25, 20, 0),
																																														child: Container(
																																															width: double.infinity,
																																															child: Text(
																																																"Total hari donasi berturut \n29 hari",
																																																style: TextStyle(
																																																	color: Color(0xFF535861),
																																																	fontSize: 10,
																																																),
																																																textAlign: TextAlign.center,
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
																											Container(
																												margin: const EdgeInsets.only( bottom: 15, left: 15),
																												child: Text(
																													"Kalender Kebaikanmu",
																													style: TextStyle(
																														color: Color(0xFF535861),
																														fontSize: 16,
																														fontWeight: FontWeight.bold,
																													),
																												),
																											),
																											IntrinsicHeight(
																												child: Container(
																													margin: const EdgeInsets.only( bottom: 5, left: 22, right: 22),
																													width: double.infinity,
																													child: Row(
																														children: [
																															Expanded(
																																child: Container(
																																	margin: const EdgeInsets.only( right: 35),
																																	width: double.infinity,
																																	child: Text(
																																		"Sen",
																																		style: TextStyle(
																																			color: Color(0xFF535861),
																																			fontSize: 10,
																																		),
																																		textAlign: TextAlign.center,
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	margin: const EdgeInsets.only( right: 34),
																																	width: double.infinity,
																																	child: Text(
																																		"Sel",
																																		style: TextStyle(
																																			color: Color(0xFF535861),
																																			fontSize: 10,
																																		),
																																		textAlign: TextAlign.center,
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	margin: const EdgeInsets.only( right: 29),
																																	width: double.infinity,
																																	child: Text(
																																		"Rab",
																																		style: TextStyle(
																																			color: Color(0xFF535861),
																																			fontSize: 10,
																																		),
																																		textAlign: TextAlign.center,
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	margin: const EdgeInsets.only( right: 28),
																																	width: double.infinity,
																																	child: Text(
																																		"Kam",
																																		style: TextStyle(
																																			color: Color(0xFF535861),
																																			fontSize: 10,
																																		),
																																		textAlign: TextAlign.center,
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	margin: const EdgeInsets.only( right: 31),
																																	width: double.infinity,
																																	child: Text(
																																		"Jum",
																																		style: TextStyle(
																																			color: Color(0xFF535861),
																																			fontSize: 10,
																																		),
																																		textAlign: TextAlign.center,
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	margin: const EdgeInsets.only( right: 33),
																																	width: double.infinity,
																																	child: Text(
																																		"Sab",
																																		style: TextStyle(
																																			color: Color(0xFF535861),
																																			fontSize: 10,
																																		),
																																		textAlign: TextAlign.center,
																																	),
																																),
																															),
																															Expanded(
																																child: Container(
																																	width: double.infinity,
																																	child: Text(
																																		"Min",
																																		style: TextStyle(
																																			color: Color(0xFF535861),
																																			fontSize: 10,
																																		),
																																		textAlign: TextAlign.center,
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
																														children: [
																															Expanded(
																																child: IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.symmetric(vertical: 11),
																																		margin: const EdgeInsets.only( right: 15),
																																		width: double.infinity,
																																		decoration: BoxDecoration(
																																			image: DecorationImage(
																																				image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/uqpwidvq_expires_30_days.png"),
																																				fit: BoxFit.fill
																																			),
																																		),
																																		child: Column(
																																			children: [
																																				Text(
																																					"2",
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
																															Expanded(
																																child: IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.symmetric(vertical: 11),
																																		margin: const EdgeInsets.only( right: 15),
																																		width: double.infinity,
																																		decoration: BoxDecoration(
																																			image: DecorationImage(
																																				image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/auljka7h_expires_30_days.png"),
																																				fit: BoxFit.fill
																																			),
																																		),
																																		child: Column(
																																			children: [
																																				Text(
																																					"3",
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
																															Expanded(
																																child: IntrinsicHeight(
																																	child: Container(
																																		padding: const EdgeInsets.symmetric(vertical: 11),
																																		margin: const EdgeInsets.only( right: 15),
																																		width: double.infinity,
																																		decoration: BoxDecoration(
																																			image: DecorationImage(
																																				image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/tp2f4lj2_expires_30_days.png"),
																																				fit: BoxFit.fill
																																			),
																																		),
																																		child: Column(
																																			children: [
																																				Text(
																																					"4",
																																					style: TextStyle(
																																						color: Color(0xFFFAFAFA),
																																						fontSize: 14,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			]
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
																																				border: Border.all(
																																					color: Color(0xFFFD853A),
																																					width: 1,
																																				),
																																				borderRadius: BorderRadius.circular(3),
																																			),
																																			padding: const EdgeInsets.symmetric(vertical: 11),
																																			margin: const EdgeInsets.only( right: 15),
																																			width: double.infinity,
																																			child: Column(
																																				children: [
																																					Text(
																																						"5",
																																						style: TextStyle(
																																							color: Color(0xFFFAFAFA),
																																							fontSize: 14,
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
																																				border: Border.all(
																																					color: Color(0xFFFD853A),
																																					width: 1,
																																				),
																																				borderRadius: BorderRadius.circular(3),
																																			),
																																			padding: const EdgeInsets.symmetric(vertical: 11),
																																			margin: const EdgeInsets.only( right: 15),
																																			width: double.infinity,
																																			child: Column(
																																				children: [
																																					Text(
																																						"6",
																																						style: TextStyle(
																																							color: Color(0xFFFAFAFA),
																																							fontSize: 14,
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
																																				border: Border.all(
																																					color: Color(0xFFFD853A),
																																					width: 1,
																																				),
																																				borderRadius: BorderRadius.circular(3),
																																			),
																																			padding: const EdgeInsets.symmetric(vertical: 11),
																																			margin: const EdgeInsets.only( right: 15),
																																			width: double.infinity,
																																			child: Column(
																																				children: [
																																					Text(
																																						"7",
																																						style: TextStyle(
																																							color: Color(0xFFFAFAFA),
																																							fontSize: 14,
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
																																				border: Border.all(
																																					color: Color(0xFFFD853A),
																																					width: 1,
																																				),
																																				borderRadius: BorderRadius.circular(3),
																																			),
																																			padding: const EdgeInsets.symmetric(vertical: 11),
																																			width: double.infinity,
																																			child: Column(
																																				children: [
																																					Text(
																																						"8",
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
																															),
																														]
																													),
																												),
																											),
																											IntrinsicHeight(
																												child: Container(
																													decoration: BoxDecoration(
																														border: Border.all(
																															color: Color(0xFFFD853A),
																															width: 1,
																														),
																														borderRadius: BorderRadius.circular(5),
																														color: Color(0xFFFAFAFA),
																													),
																													padding: const EdgeInsets.only( top: 15, bottom: 15, left: 5, right: 5),
																													margin: const EdgeInsets.only( bottom: 20, left: 15, right: 15),
																													width: double.infinity,
																													child: Row(
																														children: [
																															Container(
																																margin: const EdgeInsets.only( right: 5),
																																width: 100,
																																height: 100,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/i75qbzw3_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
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
																																					width: 174,
																																					child: Text(
																																						"Konsisten Berbagi, Konsisten Menguatkan",
																																						style: TextStyle(
																																							color: Color(0xFF535861),
																																							fontSize: 12,
																																							fontWeight: FontWeight.bold,
																																						),
																																					),
																																				),
																																				Container(
																																					margin: const EdgeInsets.only( bottom: 10),
																																					width: double.infinity,
																																					child: Text(
																																						"Donasi yang berkelanjutan membantu mereka melangkah lebih jauh. Teruskan kebaikanmu hari ini.",
																																						style: TextStyle(
																																							color: Color(0xFF717680),
																																							fontSize: 10,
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
																																							padding: const EdgeInsets.only( top: 7, bottom: 7, left: 15, right: 15),
																																							child: Column(
																																								crossAxisAlignment: CrossAxisAlignment.start,
																																								children: [
																																									Text(
																																										"Aktifkan Donasi Otomatis",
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
																												margin: const EdgeInsets.only( left: 15),
																												child: Text(
																													"Kategori yang Kamu Bantu",
																													style: TextStyle(
																														color: Color(0xFF535861),
																														fontSize: 16,
																														fontWeight: FontWeight.bold,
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
																						bottom: 0,
																						left: 15,
																						child: IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									padding: const EdgeInsets.only( bottom: 2, left: 220, right: 40),
																									transform: Matrix4.translationValues(0, 2, 0),
																									child: Column(
																										crossAxisAlignment: CrossAxisAlignment.start,
																										children: [
																											IntrinsicWidth(
																												child: IntrinsicHeight(
																													child: Stack(
																														clipBehavior: Clip.none,
																														children: [
																															Column(
																																children: [
																																	IntrinsicWidth(
																																		child: IntrinsicHeight(
																																			child: Container(
																																				decoration: BoxDecoration(
																																					border: Border.all(
																																						color: Color(0xFF53B1FD),
																																						width: 1,
																																					),
																																					borderRadius: BorderRadius.circular(5),
																																					color: Color(0xFFFAFAFA),
																																				),
																																				padding: const EdgeInsets.only( top: 10, left: 10, right: 62),
																																				child: Column(
																																					crossAxisAlignment: CrossAxisAlignment.start,
																																					children: [
																																						Text(
																																							"80x",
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
																															Positioned(
																																top: 0,
																																bottom: 0,
																																left: 0,
																																child: IntrinsicWidth(
																																	child: IntrinsicHeight(
																																		child: Container(
																																			decoration: BoxDecoration(
																																				border: Border.all(
																																					color: Color(0xFF53B1FD),
																																					width: 1,
																																				),
																																				borderRadius: BorderRadius.circular(5),
																																				color: Color(0xFFFAFAFA),
																																			),
																																			padding: const EdgeInsets.only( top: 10, left: 10, right: 61),
																																			transform: Matrix4.translationValues(-220, 0, 0),
																																			child: Column(
																																				crossAxisAlignment: CrossAxisAlignment.start,
																																				children: [
																																					Text(
																																						"113x",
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
																															),
																															Positioned(
																																top: 0,
																																bottom: 0,
																																left: 0,
																																child: IntrinsicWidth(
																																	child: IntrinsicHeight(
																																		child: Container(
																																			decoration: BoxDecoration(
																																				border: Border.all(
																																					color: Color(0xFF53B1FD),
																																					width: 1,
																																				),
																																				borderRadius: BorderRadius.circular(5),
																																				color: Color(0xFFFAFAFA),
																																			),
																																			padding: const EdgeInsets.only( top: 10, left: 10, right: 56),
																																			transform: Matrix4.translationValues(-110, 0, 0),
																																			child: Column(
																																				crossAxisAlignment: CrossAxisAlignment.start,
																																				children: [
																																					Text(
																																						"100x",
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
																				boxShadow: [
																					BoxShadow(
																						color: Color(0x40000000),
																						blurRadius: 20,
																						offset: Offset(0, 5),
																					),
																				],
																			),
																			padding: const EdgeInsets.only( top: 1),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 11),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.end,
																								children: [
																									Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.only(
																												bottomRight: Radius.circular(5),
																												bottomLeft: Radius.circular(5),
																											),
																											color: Color(0xFF53B1FD),
																										),
																										margin: const EdgeInsets.only( right: 96),
																										width: 40,
																										height: 4,
																										child: SizedBox(),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 13, left: 35, right: 35),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 30),
																											height: 34,
																											width: double.infinity,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/alzj29u6_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 30),
																											height: 34,
																											width: double.infinity,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/oeiytfr6_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 30),
																											height: 34,
																											width: double.infinity,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/msh582uz_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									),
																									Expanded(
																										child: Container(
																											margin: const EdgeInsets.only( right: 30),
																											height: 34,
																											width: double.infinity,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/a1zfb94r_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																									),
																									Expanded(
																										child: Container(
																											height: 34,
																											width: double.infinity,
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ahszh2xj_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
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