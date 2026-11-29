import 'package:flutter/material.dart';
class DAFTAR4 extends StatefulWidget {
	const DAFTAR4({super.key});
	@override
	DAFTAR4State createState() => DAFTAR4State();
}
class DAFTAR4State extends State<DAFTAR4> {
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
																			color: Color(0xFF53B1FD),
																			padding: const EdgeInsets.only( top: 11, bottom: 11, right: 15),
																			margin: const EdgeInsets.only( bottom: 25),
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/95u267qn_expires_30_days.png",
																															fit: BoxFit.fill,
																														)
																													),
																													Container(
																														margin: const EdgeInsets.only( right: 7),
																														width: 15,
																														height: 14,
																														child: Image.network(
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/1epbvo2z_expires_30_days.png",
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
																																				"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/ogg5g5p6_expires_30_days.png",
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
																															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/bjaxrmv5_expires_30_days.png",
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
																												"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/8vggq2ti_expires_30_days.png",
																												fit: BoxFit.fill,
																											)
																										),
																										Text(
																											"Masukan Kode OTP",
																											style: TextStyle(
																												color: Color(0xFFFAFAFA),
																												fontSize: 15,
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
																		margin: const EdgeInsets.only( bottom: 5),
																		child: Text(
																			"Verifikasi Nomor Telepon Anda",
																			style: TextStyle(
																				color: Color(0xFF0A0D12),
																				fontSize: 16,
																				fontWeight: FontWeight.bold,
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 45),
																		width: 311,
																		child: Text(
																			"Masukkan kode yang dikirim via Whatsapp ke\nnomor telepon (+62) ******2345",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 14,
																			),
																			textAlign: TextAlign.center,
																		),
																	),
																	IntrinsicWidth(
																		child: IntrinsicHeight(
																			child: Container(
																				margin: const EdgeInsets.only( bottom: 25),
																				child: Row(
																					children: [
																						Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFA4A7AE),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(5),
																								color: Color(0xFFF5F5F5),
																							),
																							margin: const EdgeInsets.only( right: 20),
																							width: 50,
																							height: 60,
																							child: SizedBox(),
																						),
																						Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFA4A7AE),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(5),
																								color: Color(0xFFF5F5F5),
																							),
																							margin: const EdgeInsets.only( right: 20),
																							width: 50,
																							height: 60,
																							child: SizedBox(),
																						),
																						Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFA4A7AE),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(5),
																								color: Color(0xFFF5F5F5),
																							),
																							margin: const EdgeInsets.only( right: 20),
																							width: 50,
																							height: 60,
																							child: SizedBox(),
																						),
																						Container(
																							decoration: BoxDecoration(
																								border: Border.all(
																									color: Color(0xFFA4A7AE),
																									width: 1,
																								),
																								borderRadius: BorderRadius.circular(5),
																								color: Color(0xFFF5F5F5),
																							),
																							width: 50,
																							height: 60,
																							child: SizedBox(),
																						),
																					]
																				),
																			),
																		),
																	),
																	Container(
																		margin: const EdgeInsets.only( bottom: 189),
																		child: Text(
																			"Kirim ulang kode OTP dalam 59 detik",
																			style: TextStyle(
																				color: Color(0xFF717680),
																				fontSize: 12,
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 38),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"1",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																												textAlign: TextAlign.center,
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"2",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																												textAlign: TextAlign.center,
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"3",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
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
																							margin: const EdgeInsets.only( bottom: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"4",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																												textAlign: TextAlign.center,
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"5",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																												textAlign: TextAlign.center,
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"6",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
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
																							margin: const EdgeInsets.only( bottom: 20),
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"7",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																												textAlign: TextAlign.center,
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"8",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																												textAlign: TextAlign.center,
																											),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"9",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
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
																							width: double.infinity,
																							child: Row(
																								children: [
																									Expanded(
																										child: Container(
																											color: Color(0xFFFDFDFD),
																											height: 48,
																											width: double.infinity,
																											child: SizedBox(),
																										),
																									),
																									Expanded(
																										child: Container(
																											width: double.infinity,
																											child: Text(
																												"0",
																												style: TextStyle(
																													color: Color(0xFF0A0D12),
																													fontSize: 18,
																													fontWeight: FontWeight.bold,
																												),
																												textAlign: TextAlign.center,
																											),
																										),
																									),
																									Expanded(
																										child: IntrinsicHeight(
																											child: Container(
																												color: Color(0xFFFDFDFD),
																												padding: const EdgeInsets.symmetric(vertical: 16),
																												width: double.infinity,
																												child: Column(
																													children: [
																														Container(
																															width: 22,
																															height: 15,
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/k7s03ks8_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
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