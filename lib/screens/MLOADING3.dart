import 'package:flutter/material.dart';
class MLOADING3 extends StatefulWidget {
	const MLOADING3({super.key});
	@override
	MLOADING3State createState() => MLOADING3State();
}
class MLOADING3State extends State<MLOADING3> {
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
																			margin: const EdgeInsets.only( bottom: 70),
																			width: double.infinity,
																			child: Stack(
																				clipBehavior: Clip.none,
																				children: [
																					Column(
																						crossAxisAlignment: CrossAxisAlignment.start,
																						children: [
																							IntrinsicHeight(
																								child: Container(
																									padding: const EdgeInsets.symmetric(vertical: 16),
																									width: double.infinity,
																									decoration: BoxDecoration(
																										image: DecorationImage(
																											image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/kvne871x_expires_30_days.png"),
																											fit: BoxFit.fill
																										),
																									),
																									child: Column(
																										children: [
																											IntrinsicHeight(
																												child: Container(
																													margin: const EdgeInsets.only( bottom: 412, left: 15, right: 15),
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
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/isz5uavk_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			),
																																			Container(
																																				margin: const EdgeInsets.only( right: 7),
																																				width: 15,
																																				height: 14,
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/xhcw0k2t_expires_30_days.png",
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
																																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/eop5t8ki_expires_30_days.png",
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
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/zswykiay_expires_30_days.png",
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
																											Container(
																												margin: const EdgeInsets.only( bottom: 20),
																												width: 40,
																												height: 10,
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/v0dghjh2_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											),
																											Container(
																												width: 202,
																												child: Text(
																													"Peduli yang\nMenyelamatkan",
																													style: TextStyle(
																														color: Color(0xFF53B1FD),
																														fontSize: 24,
																														fontWeight: FontWeight.bold,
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
																						bottom: 0,
																						left: 10,
																						right: 10,
																						height: 40,
																						child: Container(
																							transform: Matrix4.translationValues(0, 35, 0),
																							child: Container(
																								width: double.infinity,
																								child: Text(
																									"Dukungan kecil dari kita bisa menjadi harapan besar bagi mereka yang sedang berjuang.",
																									style: TextStyle(
																										color: Color(0xFF717680),
																										fontSize: 14,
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
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
																			child: Container(
																				decoration: BoxDecoration(
																					borderRadius: BorderRadius.circular(5),
																					color: Color(0xFF53B1FD),
																				),
																				padding: const EdgeInsets.symmetric(vertical: 8),
																				margin: const EdgeInsets.only( bottom: 15, left: 30, right: 30),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Masuk atau Daftar ",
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
																	InkWell(
																		onTap: () { print('Pressed'); },
																		child: IntrinsicHeight(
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
																				margin: const EdgeInsets.only( bottom: 81, left: 30, right: 30),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Ingin menggalang dana?",
																							style: TextStyle(
																								color: Color(0xFFA4A7AE),
																								fontSize: 16,
																							),
																						),
																					]
																				),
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