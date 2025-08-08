import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import '../../../model/match_enums.dart';
import '../../../src/generated/i18n/intl_strings.dart';
import '../../../widget/counter_widget.dart';

class CountSettingsForm extends ConsumerWidget {
  final MatchPointCount countType;
  const CountSettingsForm({
    super.key,
    required this.countType,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKeys = countType.countFormKeys;

    return Column(
      key: Key('point-count-form-$countType'),
      children: formKeys
          .map(
            (type) => getFormField(
              context,
              type,
            ),
          )
          .toList(),
    );
  }

  Widget getFormField(
    BuildContext context,
    PointSettingsType type,
  ) {
    switch (type) {
      case PointSettingsType.numberOfGames:
        return buildIntForm(
          context,
          type,
          6,
          10,
          1,
        );
      case PointSettingsType.pointsPerGame:
        return buildIntForm(
          context,
          type,
          4,
          10,
          1,
        );
      case PointSettingsType.numberOfSets:
        return buildIntForm(
          context,
          type,
          3,
          5,
          1,
        );
      case PointSettingsType.gamesPerSet:
        return buildIntForm(
          context,
          type,
          6,
          10,
          1,
        );
      case PointSettingsType.finalSetTiebreak:
        return buildBoolForm(
          context,
          type,
          true,
        );
      case PointSettingsType.tiebreakPoints:
        return buildIntForm(
          context,
          type,
          7,
          10,
          1,
        );
      case PointSettingsType.goldenPoint:
        return buildBoolForm(
          context,
          type,
          false,
        );
    }
  }

  Widget buildIntForm(
    BuildContext context,
    PointSettingsType type,
    int initialValue,
    int maxValue,
    int minValue,
  ) {
    return FormBuilderField<int>(
      name: type.name,
      validator: FormBuilderValidators.compose([
        FormBuilderValidators.required(),
        FormBuilderValidators.min(minValue),
        FormBuilderValidators.max(maxValue),
      ]),
      initialValue: initialValue,
      builder: (FormFieldState<dynamic> field) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            children: [
              Text(
                type.getTitle(IntlStrings.of(context)),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: CounterWidget(
                    countChanged: (value) {
                      field.didChange(value);
                    },
                    count: int.tryParse(field.value.toString()) ?? initialValue,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildBoolForm(
    BuildContext context,
    PointSettingsType type,
    bool initialValue,
  ) {
    return FormBuilderSwitch(
      name: type.name,
      decoration: InputDecoration(border: InputBorder.none),
      initialValue: initialValue,
      title: Text(
        type.getTitle(IntlStrings.of(context)),
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      controlAffinity: ListTileControlAffinity.trailing,
    );
  }
}
