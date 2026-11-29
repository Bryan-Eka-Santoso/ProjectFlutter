import 'package:flutter/material.dart';
class PESAN extends StatefulWidget {
	const PESAN({super.key});
	@override
	PESANState createState() => PESANState();
}
class PESANState extends State<PESAN> {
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
															margin: const EdgeInsets.only( bottom: 20),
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/qmsfwi8b_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/fyt76lus_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/d2j2wjp7_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/2k02q5z9_expires_30_days.png",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/kog00qd5_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Pesan",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/wdrlhsbh_expires_30_days.png",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/o4cychet_expires_30_days.png",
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
																										hintText: "Cari Pengguna atau Pesan",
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
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 20, left: 20, right: 20),
															width: double.infinity,
															child: Row(
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(200),
																		),
																		margin: const EdgeInsets.only( right: 10),
																		width: 70,
																		height: 70,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(200),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/3koo1uif_expires_30_days.png",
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
																						margin: const EdgeInsets.only( bottom: 5),
																						child: Text(
																							"Nadira Alviana",
																							style: TextStyle(
																								color: Color(0xFF535861),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					Container(
																						margin: const EdgeInsets.only( right: 69),
																						child: Text(
																							"Okayyy",
																							style: TextStyle(
																								color: Color(0xFF717680),
																								fontSize: 14,
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																	Expanded(
																		child: Container(
																			width: double.infinity,
																			child: SizedBox(),
																		),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"08.30",
																							style: TextStyle(
																								color: Color(0xFF53B1FD),
																								fontSize: 12,
																								fontWeight: FontWeight.bold,
																							),
																						),
																					),
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( top: 2, bottom: 2, left: 10, right: 10),
																								decoration: BoxDecoration(
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/kt92wxrc_expires_30_days.png"),
																										fit: BoxFit.fill
																									),
																								),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"1",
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
														margin: const EdgeInsets.only( bottom: 20),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 20, left: 20, right: 20),
															width: double.infinity,
															child: Row(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(200),
																		),
																		margin: const EdgeInsets.only( right: 10),
																		width: 70,
																		height: 70,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(200),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/xvhrmlog_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( top: 10, right: 20),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 5),
																							child: Text(
																								"Rizky Ramadhan",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									width: double.infinity,
																									child: Row(
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 5),
																												width: 19,
																												height: 19,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/rorqdn12_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																											Text(
																												"Pernah ke panti ini kah?",
																												style: TextStyle(
																													color: Color(0xFFA4A7AE),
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
																	),
																	Container(
																		margin: const EdgeInsets.only( top: 13),
																		child: Text(
																			"08.24",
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
													Container(
														color: Color(0xFFD5D7DA),
														margin: const EdgeInsets.only( bottom: 20),
														height: 1,
														width: double.infinity,
														child: SizedBox(),
													),
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 20, left: 20, right: 20),
															width: double.infinity,
															child: Row(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(200),
																		),
																		margin: const EdgeInsets.only( right: 10),
																		width: 70,
																		height: 70,
																		child: ClipRRect(
																			borderRadius: BorderRadius.circular(200),
																			child: Image.network(
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/fzizte1j_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( top: 10, right: 24),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 5),
																							child: Text(
																								"Aurelia Maheswari",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						IntrinsicWidth(
																							child: IntrinsicHeight(
																								child: Container(
																									width: double.infinity,
																									child: Row(
																										children: [
																											Container(
																												margin: const EdgeInsets.only( right: 5),
																												width: 19,
																												height: 19,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/j4e5c5ip_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																											Text(
																												"Iyaa, kasihan si mereka",
																												style: TextStyle(
																													color: Color(0xFFA4A7AE),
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
																	),
																	Container(
																		margin: const EdgeInsets.only( top: 13),
																		child: Text(
																			"07.33",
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
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 181),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Container(
																		color: Color(0xFFD5D7DA),
																		margin: const EdgeInsets.only( bottom: 20),
																		height: 1,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 20, left: 20, right: 20),
																			width: double.infinity,
																			child: Row(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(200),
																						),
																						margin: const EdgeInsets.only( right: 10),
																						width: 70,
																						height: 70,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(200),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/32jjh5wn_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					Expanded(
																						child: IntrinsicHeight(
																							child: Container(
																								padding: const EdgeInsets.only( right: 45),
																								margin: const EdgeInsets.only( top: 10, right: 20),
																								width: double.infinity,
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 5),
																											child: Text(
																												"Panti Asuhan Sejahtera",
																												style: TextStyle(
																													color: Color(0xFF535861),
																													fontSize: 16,
																													fontWeight: FontWeight.bold,
																												),
																											),
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Container(
																													width: double.infinity,
																													child: Row(
																														children: [
																															Container(
																																margin: const EdgeInsets.only( right: 5),
																																width: 19,
																																height: 19,
																																child: Image.network(
																																	"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ygcfptk7_expires_30_days.png",
																																	fit: BoxFit.fill,
																																)
																															),
																															Text(
																																"Baik, terima kasih",
																																style: TextStyle(
																																	color: Color(0xFFA4A7AE),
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
																					),
																					Container(
																						margin: const EdgeInsets.only( top: 13),
																						child: Text(
																							"07.20",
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
													IntrinsicHeight(
														child: Container(
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				color: Color(0xFFE9EAEB),
																				padding: const EdgeInsets.only( top: 14, bottom: 14, left: 69, right: 69),
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Text(
																							"Pesan",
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
																	IntrinsicHeight(
																		child: Container(
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.end,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								color: Color(0xFFFAFAFA),
																								padding: const EdgeInsets.only( top: 14, bottom: 14, left: 52, right: 52),
																								child: Column(
																									crossAxisAlignment: CrossAxisAlignment.start,
																									children: [
																										Text(
																											"Komunitas",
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