import 'package:flutter/material.dart';
class TAMBAHPOSTINGAN2 extends StatefulWidget {
	const TAMBAHPOSTINGAN2({super.key});
	@override
	TAMBAHPOSTINGAN2State createState() => TAMBAHPOSTINGAN2State();
}
class TAMBAHPOSTINGAN2State extends State<TAMBAHPOSTINGAN2> {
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
											image: NetworkImage("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/fs40abww_expires_30_days.png"),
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
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nV8IyCpIIC/gcsye6zk_expires_30_days.png",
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