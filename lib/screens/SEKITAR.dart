import 'package:flutter/material.dart';
class SEKITAR extends StatefulWidget {
	const SEKITAR({super.key});
	@override
	SEKITARState createState() => SEKITARState();
}
class SEKITARState extends State<SEKITAR> {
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
														padding: const EdgeInsets.only( top: 13, bottom: 13, right: 15),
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
																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/oxm8jnl3_expires_30_days.png",
																										fit: BoxFit.fill,
																									)
																								),
																								Container(
																									margin: const EdgeInsets.only( right: 7),
																									width: 15,
																									height: 14,
																									child: Image.network(
																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ghub57ua_expires_30_days.png",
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/w2yqclts_expires_30_days.png",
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
																										"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ehjsiusy_expires_30_days.png",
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
																			margin: const EdgeInsets.only( bottom: 15, left: 15),
																			child: Row(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( right: 5),
																						width: 25,
																						height: 25,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/7b47yzfi_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																					Text(
																						"Sekitar",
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
																IntrinsicHeight(
																	child: Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(5),
																			color: Color(0xFFFDFDFD),
																		),
																		padding: const EdgeInsets.only( left: 6, right: 6),
																		margin: const EdgeInsets.only( left: 15),
																		width: double.infinity,
																		child: Row(
																			children: [
																				Container(
																					margin: const EdgeInsets.only( right: 6),
																					width: 20,
																					height: 20,
																					child: Image.network(
																						"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/lzl8w1qy_expires_30_days.png",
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
																									hintText: "Cari Lokasi Panti",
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
														width: double.infinity,
														child: Column(
															crossAxisAlignment: CrossAxisAlignment.start,
															children: [
																Container(
																	height: 675,
																	width: double.infinity,
																	child: SizedBox(),
																),
															]
														),
													),
												),
												IntrinsicHeight(
													child: Container(
														padding: const EdgeInsets.only( top: 217),
														width: double.infinity,
														height: double.infinity,
														decoration: BoxDecoration(
															image: DecorationImage(
																image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/vky37wwq_expires_30_days.png"),
																fit: BoxFit.fill
															),
														),
														child: Column(
															crossAxisAlignment: CrossAxisAlignment.start,
															children: [
																IntrinsicHeight(
																	child: Container(
																		margin: const EdgeInsets.only( bottom: 383),
																		width: double.infinity,
																		child: Column(
																			crossAxisAlignment: CrossAxisAlignment.end,
																			children: [
																				Container(
																					margin: const EdgeInsets.only( right: 50),
																					width: 117,
																					height: 73,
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
						],
					),
				),
			),
		);
	}
}