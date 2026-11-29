import 'package:flutter/material.dart';
class MASUK5 extends StatefulWidget {
	const MASUK5({super.key});
	@override
	MASUK5State createState() => MASUK5State();
}
class MASUK5State extends State<MASUK5> {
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
									width: double.infinity,
									height: double.infinity,
									decoration: BoxDecoration(
										image: DecorationImage(
											image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/1d2r9ld5_expires_30_days.png"),
											fit: BoxFit.fill
										),
									),
									child: Column(
										crossAxisAlignment: CrossAxisAlignment.start,
										children: [
											Expanded(
												child: IntrinsicHeight(
													child: Container(
														width: double.infinity,
														height: double.infinity,
														child: SingleChildScrollView(
															padding: const EdgeInsets.only( top: 360),
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			width: double.infinity,
																			child: Column(
																				children: [
																					Container(
																						margin: const EdgeInsets.only( bottom: 358),
																						width: 80,
																						height: 80,
																						child: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/clb1zgbr_expires_30_days.png",
																							fit: BoxFit.fill,
																						)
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
										]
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