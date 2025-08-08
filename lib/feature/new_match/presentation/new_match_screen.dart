import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';

import '../../../model/match_enums.dart';
import '../../../service/form/form_state.dart';
import '../../../src/generated/i18n/intl_strings.dart';
import '../../../theme/spacer.dart';
import '../../../widget/custom_choice_chip.dart';
import '../../../widget/error_box.dart';
import '../../../widget/sliver_helpers.dart';
import '../data/new_match_controller.dart';
import 'count_settings_form.dart';

class NewMatchScreen extends ConsumerStatefulWidget {
  const NewMatchScreen({super.key});

  @override
  ConsumerState createState() => _NewMatchScreenState();
}

class _NewMatchScreenState extends ConsumerState<NewMatchScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  final _typeName = 'type';
  final _sportName = 'sport';
  final _pointCountName = 'pointCount';

  @override
  Widget build(BuildContext context) {
    final loc = IntlStrings.of(context);
    final type = _formKey.currentState?.fields[_typeName]?.value as MatchType?;
    final pointCount = _formKey.currentState?.fields[_pointCountName]?.value
        as MatchPointCount?;
    final textTheme = TextTheme.of(context);

    final controller = ref.watch(newMatchControllerProvider);

    ref.listen(
      newMatchControllerProvider,
      (_, state) => switch (state) {
        SubmitFormStateSuccess() => context.pop(),
        _ => null,
      },
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.newMatchTitle),
        leading: CloseButton(),
      ),
      bottomNavigationBar: SafeArea(
        child: buildBottomNavigationBar(
          controller,
          loc,
        ),
      ),
      body: FormBuilder(
        key: _formKey,
        child: CustomScrollView(
          slivers: [
            SliverHelpers.sliverHeader(loc.newMatchSportTitle, textTheme),
            buildChoiceChipForm(_sportName, MatchSport.values),
            SliverHelpers.sliverHeader(loc.newMatchPointCountTitle, textTheme),
            buildChoiceChipForm(_pointCountName, MatchPointCount.values),
            buildPointCountForm(pointCount),
            SliverHelpers.sliverHeader(loc.newMatchTypeTitle, textTheme),
            buildChoiceChipForm(_typeName, MatchType.values),
            buildPlayerForms(type),
          ],
        ),
      ),
    );
  }

  Widget buildBottomNavigationBar(
    SubmitFormState controller,
    IntlStrings loc,
  ) {
    Widget widget = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16.0,
      ),
      child: ElevatedButton(
        onPressed: controller.isLoading
            ? null
            : () {
                if (_formKey.currentState?.saveAndValidate() ?? false) {
                  ref
                      .read(newMatchControllerProvider.notifier)
                      .submitForm(_formKey.currentState?.fields);
                }
              },
        child: Text(
          loc.newMatchStartMatchButton,
        ),
      ),
    );

    if (controller.isError) {
      widget = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ErrorBox(
            title: loc.newMatchBackendError,
          ),
          VSpacer.small,
          widget,
        ],
      );
    }

    return widget;
  }

  Widget buildChoiceChipForm<T extends ChipItem>(
    String name,
    List<T> chips,
  ) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      sliver: SliverToBoxAdapter(
        child: FormBuilderField<T>(
          name: name,
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(),
          ]),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          builder: (field) {
            return InputDecorator(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                errorText: field.errorText,
              ),
              child: CustomChoiceChip<T>(
                selections: chips,
                selected: field.value,
                onChanged: (value) => setState(() => field.didChange(value)),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildPlayerForms(MatchType? type) {
    final loc = IntlStrings.of(context);
    final textTheme = TextTheme.of(context);
    List<Widget> children = [];
    if (type == null) {
      children.add(
        SizedBox.shrink(),
      );
    } else {
      children.add(
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 8.0,
          ),
          child: Text(
            loc.newMatchPlayers,
            style: textTheme.headlineMedium,
          ),
        ),
      );

      children.addAll(type.playerFormKeys.map(
        (name) => playerTextField(
          name,
          type.playerFormLabel(name, loc),
          textTheme,
        ),
      ));
    }

    return SliverHelpers.sliverAnimatedSwitcher(
      Column(
        key: ValueKey(type),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget playerTextField(
    String name,
    String label,
    TextTheme textTheme,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: 16.0,
      ),
      child: FormBuilderTextField(
        name: name,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        autofillHints: [AutofillHints.name],
        keyboardType: TextInputType.name,
        validator: FormBuilderValidators.compose([
          FormBuilderValidators.required(),
          FormBuilderValidators.minLength(2),
          FormBuilderValidators.maxLength(30),
        ]),
        style: textTheme.bodyMedium,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: label,
          labelStyle: textTheme.bodyMedium,
        ),
      ),
    );
  }

  Widget buildPointCountForm(
    MatchPointCount? countType,
  ) {
    Widget child = switch (countType) {
      null => SizedBox.shrink(),
      _ => CountSettingsForm(countType: countType)
    };

    return SliverPadding(
      padding: const EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: 16.0,
      ),
      sliver: SliverHelpers.sliverAnimatedSwitcher(child),
    );
  }
}
