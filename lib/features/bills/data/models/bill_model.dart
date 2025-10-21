import 'package:freezed_annotation/freezed_annotation.dart';
import 'bill_response.dart';
import '../../domain/entities/bill.dart' as entity;

part 'bill_model.freezed.dart';

@freezed
abstract class BillModel with _$BillModel {
  const BillModel._();

  const factory BillModel({
    required String name,
    required String account,
    required String amount,
    required String status,
    String? logoUrl,
    String? logoBgColor,
    String? logoShape,
    FlipperConfigModel? flipperConfig,
    String? paymentTag,
  }) = _BillModel;

  factory BillModel.fromCardBody(CardBody body) {
    FlipperConfigModel? config;

    if (body.flipperConfig != null) {
      final texts = [
        ...body.flipperConfig!.items.map((item) => item.text),
        if (body.flipperConfig!.finalStage != null)
          body.flipperConfig!.finalStage!.text,
      ];

      if (texts.isNotEmpty) {
        config = FlipperConfigModel(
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

  entity.Bill toEntity() {
    return entity.Bill(
      name: name,
      account: account,
      amount: amount,
      status: status,
      logoUrl: logoUrl,
      logoBgColor: logoBgColor,
      logoShape: logoShape,
      flipperConfig: flipperConfig?.toEntity(),
      paymentTag: paymentTag,
    );
  }
}

@freezed
abstract class FlipperConfigModel with _$FlipperConfigModel {
  const FlipperConfigModel._();

  const factory FlipperConfigModel({
    required List<String> texts,
    required Duration displayDuration,
    required int flipCount,
  }) = _FlipperConfigModel;

  entity.FlipperConfig toEntity() {
    return entity.FlipperConfig(
      texts: texts,
      displayDuration: displayDuration,
      flipCount: flipCount,
    );
  }
}
