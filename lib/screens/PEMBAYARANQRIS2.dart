import 'package:flutter/material.dart';
class PEMBAYARANQRIS2 extends StatefulWidget {
	const PEMBAYARANQRIS2({super.key});
	@override
	PEMBAYARANQRIS2State createState() => PEMBAYARANQRIS2State();
}
class PEMBAYARANQRIS2State extends State<PEMBAYARANQRIS2> {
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
													Container(
														height: 800,
														width: double.infinity,
														child: Image.network(
															"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/eg9yi3n6_expires_30_days.png",
															fit: BoxFit.fill,
														)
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