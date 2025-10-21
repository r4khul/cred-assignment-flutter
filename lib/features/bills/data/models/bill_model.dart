import 'package:freezed_annotation/freezed_annotation.dart';
import 'bill_response.dart';

part 'bill_model.freezed.dart';

@freezed
abstract class BillModel with _$BillModel {
  const factory BillModel({
    required String name,
    required String account,
    required String amount,
    required String status,
    String? logoUrl,
    String? logoBgColor,
    String? logoShape,
    FlipperConfig? flipperConfig,
    String? paymentTag,
  }) = _BillModel;

  factory BillModel.fromCardBody(CardBody body) {
    FlipperConfig? config;

    if (body.flipperConfig != null) {
      final texts = [
        ...body.flipperConfig!.items.map((item) => item.text),
        if (body.flipperConfig!.finalStage != null)
          body.flipperConfig!.finalStage!.text,
      ];

      if (texts.isNotEmpty) {
        config = FlipperConfig(
          texts: texts,
          displayDuration: Duration(
            milliseconds: body.flipperConfig!.flipDelay,
          ),
          flipCount: body.flipperConfig!.flipCount,
        );
      }
    }

    return BillModel(
      name: body.title,
      account: body.subTitle,
      amount: body.paymentAmount,
      status: body.flipperConfig?.finalStage?.text ?? body.footerText ?? '',
      logoUrl: body.logo?.url,
      logoBgColor: body.logo?.bgColor,
      logoShape: body.logo?.shape,
      flipperConfig: config,
      paymentTag: body.paymentTag,
    );
  }
}

@freezed
abstract class FlipperConfig with _$FlipperConfig {
  const factory FlipperConfig({
    required List<String> texts,
    required Duration displayDuration,
    required int flipCount,
  }) = _FlipperConfig;
}
