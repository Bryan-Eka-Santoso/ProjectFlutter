import 'package:flutter/material.dart';
class INFORMASIDONASI extends StatefulWidget {
	const INFORMASIDONASI({super.key});
	@override
	INFORMASIDONASIState createState() => INFORMASIDONASIState();
}
class INFORMASIDONASIState extends State<INFORMASIDONASI> {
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
															padding: const EdgeInsets.only( top: 11, bottom: 11, right: 15),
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/hgo7xgcf_expires_30_days.png",
																											fit: BoxFit.fill,
																										)
																									),
																									Container(
																										margin: const EdgeInsets.only( right: 7),
																										width: 15,
																										height: 14,
																										child: Image.network(
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/j9ssrwlt_expires_30_days.png",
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
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/88678rgx_expires_30_days.png",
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
																											"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4hfle1ml_expires_30_days.png",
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
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/uq4zo2fj_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						),
																						Text(
																							"Informasi Donasi",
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
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			padding: const EdgeInsets.only( top: 150),
																			margin: const EdgeInsets.only( bottom: 15),
																			width: double.infinity,
																			decoration: BoxDecoration(
																				image: DecorationImage(
																					image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/n3e4r6s7_expires_30_days.png"),
																					fit: BoxFit.fill
																				),
																			),
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.end,
																				children: [
																					Container(
																						width: 50,
																						height: 50,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/yfc7hxii_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 15),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicWidth(
																						child: IntrinsicHeight(
																							child: Container(
																								margin: const EdgeInsets.only( bottom: 15, left: 15),
																								child: Row(
																									children: [
																										Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(100),
																											),
																											margin: const EdgeInsets.only( right: 15),
																											width: 50,
																											height: 50,
																											child: ClipRRect(
																												borderRadius: BorderRadius.circular(100),
																												child: Image.network(
																													"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/5n0scmf4_expires_30_days.png",
																													fit: BoxFit.fill,
																												)
																											)
																										),
																										IntrinsicWidth(
																											child: IntrinsicHeight(
																												child: Column(
																													crossAxisAlignment: CrossAxisAlignment.start,
																													children: [
																														IntrinsicWidth(
																															child: IntrinsicHeight(
																																child: Container(
																																	margin: const EdgeInsets.only( bottom: 5, right: 24),
																																	child: Row(
																																		children: [
																																			Container(
																																				margin: const EdgeInsets.only( right: 8),
																																				child: Text(
																																					"Cahaya Pendidikan",
																																					style: TextStyle(
																																						color: Color(0xFF535861),
																																						fontSize: 14,
																																						fontWeight: FontWeight.bold,
																																					),
																																				),
																																			),
																																			Container(
																																				width: 19,
																																				height: 19,
																																				child: Image.network(
																																					"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/4ybp7dnz_expires_30_days.png",
																																					fit: BoxFit.fill,
																																				)
																																			),
																																		]
																																	),
																																),
																															),
																														),
																														Text(
																															"Cahaya Pendidikan Terverifikasi",
																															style: TextStyle(
																																color: Color(0xFF717680),
																																fontSize: 12,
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
																	Container(
																		margin: const EdgeInsets.only( bottom: 15, left: 20, right: 39),
																		width: double.infinity,
																		child: Text(
																			"Bersama Hadirkan Harapan di Ruang Kelas",
																			style: TextStyle(
																				color: Color(0xFF535861),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( left: 20),
																		child: Text(
																			"Terkumpul",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 14,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 15, left: 20),
																		child: Text(
																			"Rp120.170.000",
																			style: TextStyle(
																				color: Color(0xFF53B1FD),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		decoration: BoxDecoration(
																			borderRadius: BorderRadius.circular(5),
																			color: Color(0xFF53B1FD),
																		),
																		margin: const EdgeInsets.only( bottom: 12, left: 20, right: 20),
																		height: 4,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 3, left: 63),
																				child: Row(
																					children: [
																						Container(
																							margin: const EdgeInsets.only( right: 154),
																							child: Text(
																								"11.234",
																								style: TextStyle(
																									color: Color(0xFF535861),
																									fontSize: 16,
																									fontWeight: FontWeight.bold,
																								),
																							),
																						),
																						Text(
																							"10",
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
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 15, left: 29, right: 29),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					Text(
																						"Orang Berdonasi",
																						style: TextStyle(
																							color: Color(0xFF717680),
																							fontSize: 14,
																						),
																					),
																					Text(
																						"Laporan Kegiatan",
																						style: TextStyle(
																							color: Color(0xFF717680),
																							fontSize: 14,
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
																				margin: const EdgeInsets.only( bottom: 15, left: 20, right: 20),
																				width: double.infinity,
																				child: Column(
																					children: [
																						Text(
																							"Donasi Otomatis",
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
																		color: Color(0xFFD5D7DA),
																		margin: const EdgeInsets.only( bottom: 15),
																		height: 1,
																		width: double.infinity,
																		child: SizedBox(),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 5, left: 20),
																		child: Text(
																			"Cerita Penggalangan Dana",
																			style: TextStyle(
																				color: Color(0xFF535861),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 15, left: 20),
																		child: Text(
																			"20 Januari 2025",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 14,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.symmetric(horizontal: 20),
																		width: double.infinity,
																		child: Text(
																			"Di balik dinding bambu dan bangku kayu yang usang, anak-anak ini terus belajar dengan penuh semangat meski dalam keterbatasan fasilitas dan ruang kelas yang belum layak. Melalui penggalangan dana ini, kami mengajak Anda membantu memperbaiki ruang belajar, menyediakan perlengkapan yang memadai, dan menciptakan lingkungan yang lebih aman serta nyaman agar mereka dapat meraih masa depan yang lebih baik melalui pendidikan.",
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