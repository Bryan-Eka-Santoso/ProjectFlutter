import 'package:flutter/material.dart';
class MENUSCREEN extends StatefulWidget {
	const MENUSCREEN({super.key});
	@override
	MENUSCREENState createState() => MENUSCREENState();
}
class MENUSCREENState extends State<MENUSCREEN> {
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
														width: double.infinity,
														child: Column(
															crossAxisAlignment: CrossAxisAlignment.start,
															children: [
																IntrinsicHeight(
																	child: Container(
																		color: Color(0x80000000),
																		padding: const EdgeInsets.only( top: 12),
																		width: double.infinity,
																		child: Column(
																			crossAxisAlignment: CrossAxisAlignment.start,
																			children: [
																				IntrinsicHeight(
																					child: Container(
																						margin: const EdgeInsets.only( bottom: 28, left: 15, right: 15),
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
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/me82bz6c_expires_30_days.png",
																														fit: BoxFit.fill,
																													)
																												),
																												Container(
																													margin: const EdgeInsets.only( right: 7),
																													width: 15,
																													height: 14,
																													child: Image.network(
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/xh6sqzlr_expires_30_days.png",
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
																																			"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/maej2412_expires_30_days.png",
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
																														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/l1v77g5w_expires_30_days.png",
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
																						margin: const EdgeInsets.only( bottom: 25, left: 25, right: 25),
																						width: double.infinity,
																						child: Row(
																							children: [
																								Expanded(
																									child: IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( right: 14),
																											width: double.infinity,
																											child: Column(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(50),
																																	color: Color(0xFFFAFAFA),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 5),
																																margin: const EdgeInsets.only( bottom: 5),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			width: 40,
																																			height: 40,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/tu05swe2_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Text(
																														"Google",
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
																								Expanded(
																									child: IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( right: 15),
																											width: double.infinity,
																											child: Column(
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(50),
																																	color: Color(0xFFFAFAFA),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 5),
																																margin: const EdgeInsets.only( bottom: 5),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(30),
																																			),
																																			width: 40,
																																			height: 40,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(30),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/eiu8u5w0_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Text(
																														"Play Store",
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
																								Expanded(
																									child: IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( right: 15),
																											width: double.infinity,
																											child: Column(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(50),
																																	color: Color(0xFFFAFAFA),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 3),
																																margin: const EdgeInsets.only( bottom: 5),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			decoration: BoxDecoration(
																																				borderRadius: BorderRadius.circular(50),
																																			),
																																			width: 44,
																																			height: 44,
																																			child: ClipRRect(
																																				borderRadius: BorderRadius.circular(50),
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/6vpxihbm_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			)
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Text(
																														"Drive",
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
																								Expanded(
																									child: IntrinsicHeight(
																										child: Container(
																											margin: const EdgeInsets.only( right: 15),
																											width: double.infinity,
																											child: Column(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(50),
																																	color: Color(0xFFFAFAFA),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 13),
																																margin: const EdgeInsets.only( bottom: 5),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			width: 32,
																																			height: 24,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/vrbwbfk7_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Text(
																														"Gmail",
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
																								Expanded(
																									child: IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Column(
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicHeight(
																															child: Container(
																																decoration: BoxDecoration(
																																	borderRadius: BorderRadius.circular(50),
																																	color: Color(0xFFFAFAFA),
																																),
																																padding: const EdgeInsets.symmetric(vertical: 8),
																																margin: const EdgeInsets.only( bottom: 5),
																																width: double.infinity,
																																child: Column(
																																	children: [
																																		Container(
																																			width: 34,
																																			height: 34,
																																			child: Image.network(
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/biz0abqm_expires_30_days.png",
																																				fit: BoxFit.fill,
																																			)
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Text(
																														"Foto",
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
																				IntrinsicWidth(
																					child: IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 502, left: 25),
																							child: Row(
																								children: [
																									IntrinsicWidth(
																										child: IntrinsicHeight(
																											child: Container(
																												margin: const EdgeInsets.only( right: 13),
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														InkWell(
																															onTap: () { print('Pressed'); },
																															child: IntrinsicWidth(
																																child: IntrinsicHeight(
																																	child: Container(
																																		decoration: BoxDecoration(
																																			borderRadius: BorderRadius.circular(50),
																																			color: Color(0xFFFAFAFA),
																																		),
																																		padding: const EdgeInsets.all(5),
																																		margin: const EdgeInsets.only( bottom: 5),
																																		child: Column(
																																			crossAxisAlignment: CrossAxisAlignment.start,
																																			children: [
																																				Container(
																																					decoration: BoxDecoration(
																																						borderRadius: BorderRadius.circular(20),
																																					),
																																					width: 40,
																																					height: 40,
																																					child: ClipRRect(
																																						borderRadius: BorderRadius.circular(20),
																																						child: Image.network(
																																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4bm7jcqt_expires_30_days.png",
																																							fit: BoxFit.fill,
																																						)
																																					)
																																				),
																																			]
																																		),
																																	),
																																),
																															),
																														),
																														Container(
																															margin: const EdgeInsets.only( left: 11),
																															child: Text(
																																"Meet",
																																style: TextStyle(
																																	color: Color(0xFFFAFAFA),
																																	fontSize: 10,
																																	fontWeight: FontWeight.bold,
																																),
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
																												crossAxisAlignment: CrossAxisAlignment.start,
																												children: [
																													InkWell(
																														onTap: () { print('Pressed'); },
																														child: IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(50),
																																		color: Color(0xFFFAFAFA),
																																	),
																																	padding: const EdgeInsets.all(5),
																																	margin: const EdgeInsets.only( bottom: 5),
																																	child: Column(
																																		crossAxisAlignment: CrossAxisAlignment.start,
																																		children: [
																																			Container(
																																				width: 40,
																																				height: 40,
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/3j4o4ky9_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Text(
																														"Bantu Kita",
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
																								]
																							),
																						),
																					),
																				),
																				IntrinsicHeight(
																					child: Container(
																						margin: const EdgeInsets.only( bottom: 25, left: 27, right: 27),
																						width: double.infinity,
																						child: Row(
																							children: [
																								Expanded(
																									child: Container(
																										margin: const EdgeInsets.only( right: 35),
																										height: 50,
																										width: double.infinity,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/k5hzzziy_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								),
																								Expanded(
																									child: Container(
																										margin: const EdgeInsets.only( right: 36),
																										height: 50,
																										width: double.infinity,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/a73ekwxj_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								),
																								Expanded(
																									child: Container(
																										margin: const EdgeInsets.only( right: 35),
																										height: 50,
																										width: double.infinity,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/h0dsud4s_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																								),
																								Expanded(
																									child: Container(
																										decoration: BoxDecoration(
																											borderRadius: BorderRadius.circular(15),
																										),
																										height: 50,
																										width: double.infinity,
																										child: ClipRRect(
																											borderRadius: BorderRadius.circular(15),
																											child: Image.network(
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/62hdtqbe_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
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
												Container(
													height: 1,
													width: double.infinity,
													child: Image.network(
														"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/cez686d6_expires_30_days.png",
														fit: BoxFit.fill,
													)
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