import 'package:flutter/material.dart';
class KOMUNITAS extends StatefulWidget {
	const KOMUNITAS({super.key});
	@override
	KOMUNITASState createState() => KOMUNITASState();
}
class KOMUNITASState extends State<KOMUNITAS> {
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
																			margin: const EdgeInsets.only( bottom: 12),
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/fue5qiu4_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/zcf78f01_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/xpwr65hn_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/9iqkcc5m_expires_30_days.png",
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
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/rnbkz3ds_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Text(
																										"Komunitas",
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
																					Container(
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/q7oc03dr_expires_30_days.png",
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/y1kkw1zo_expires_30_days.png",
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
																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/7957rcrx_expires_30_days.png",
																				fit: BoxFit.fill,
																			)
																		)
																	),
																	Expanded(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( right: 31),
																				width: double.infinity,
																				child: Column(
																					crossAxisAlignment: CrossAxisAlignment.start,
																					children: [
																						Container(
																							margin: const EdgeInsets.only( bottom: 5),
																							child: Text(
																								"Komunitas R. DariKita",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Text(
																							"Nadia Alviana: Okayy",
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
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 6),
																						child: Text(
																							"08.45",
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
																								padding: const EdgeInsets.only( top: 2, bottom: 2, left: 9, right: 9),
																								decoration: BoxDecoration(
																									image: DecorationImage(
																										image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/mqp4v3sj_expires_30_days.png"),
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
													IntrinsicHeight(
														child: Container(
															margin: const EdgeInsets.only( bottom: 403),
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ewnpx12i_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																					Container(
																						margin: const EdgeInsets.only( top: 9),
																						child: Text(
																							"Relawan Surabaya P...",
																							style: TextStyle(
																								color: Color(0xFF535861),
																								fontSize: 16,
																								fontWeight: FontWeight.bold,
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
																							child: Container(
																								margin: const EdgeInsets.only( top: 12),
																								child: Column(
																									children: [
																										Container(
																											margin: const EdgeInsets.only( bottom: 7),
																											child: Text(
																												"08.45",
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
																															image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/b6rrz98b_expires_30_days.png"),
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
																				color: Color(0xFFFAFAFA),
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
																								color: Color(0xFFE9EAEB),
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