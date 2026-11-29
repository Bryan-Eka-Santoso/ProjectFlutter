import 'package:flutter/material.dart';
class CHANGEINDO extends StatefulWidget {
	const CHANGEINDO({super.key});
	@override
	CHANGEINDOState createState() => CHANGEINDOState();
}
class CHANGEINDOState extends State<CHANGEINDO> {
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
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											padding: const EdgeInsets.only( top: 462),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																borderRadius: BorderRadius.only(
																	topLeft: Radius.circular(20),
																	topRight: Radius.circular(20),
																),
																color: Color(0xFFFDFDFD),
															),
															padding: const EdgeInsets.only( top: 20),
															width: double.infinity,
															child: Column(
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 10, left: 16, right: 16),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Container(
																						width: 30,
																						height: 30,
																						child: SizedBox(),
																					),
																					Text(
																						"Ganti Bahasa",
																						style: TextStyle(
																							color: Color(0xFF0A0D12),
																							fontSize: 24,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						width: 30,
																						height: 30,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/0mzq0srs_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 40),
																		child: Text(
																			"Bahasa apa yang Anda gunakan?",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 16,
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
																			padding: const EdgeInsets.only( top: 14, bottom: 14, left: 13, right: 13),
																			margin: const EdgeInsets.only( bottom: 10, left: 30, right: 30),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"English",
																						style: TextStyle(
																							color: Color(0xFF0A0D12),
																							fontSize: 16,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						width: 20,
																						height: 20,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/oii2clqu_expires_30_days.png",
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
																				border: Border.all(
																					color: Color(0xFFA4A7AE),
																					width: 1,
																				),
																				borderRadius: BorderRadius.circular(5),
																				color: Color(0xFFFAFAFA),
																			),
																			padding: const EdgeInsets.only( top: 14, bottom: 14, left: 13, right: 13),
																			margin: const EdgeInsets.only( bottom: 25, left: 30, right: 30),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"Indonesia",
																						style: TextStyle(
																							color: Color(0xFF0A0D12),
																							fontSize: 16,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						width: 20,
																						height: 20,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/kj8xq7lv_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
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
																				margin: const EdgeInsets.only( bottom: 28, left: 30, right: 30),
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