import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ui_kit/ui_kit.dart';

void main() {
  group('UiKit', () {
    group('Buttons', () {
      testWidgets('orange', (tester) async {
        final testText = 'testText';
        late BuildContext buildContext;
        await tester.pumpWidget(
          Builder(
            builder: (context) {
              buildContext = context;
              return MaterialAppWrapper(
                widgets: (context) => [
                  CustomButton(type: .orange, onPressed: () {}, text: testText),
                ],
              );
            },
          ),
        );
        final color = switch (MediaQuery.platformBrightnessOf(buildContext)) {
          .dark => Color(0xFFC8CDDE),
          .light => Color(0xFF433E36),
        };
        Text text = tester.firstWidget(find.byType(Text));
        expect(text.data, testText, reason: 'Text');
        expect(text.style!.color, color, reason: 'TextColor');
      });
      testWidgets('simple', (tester) async {
        final testText = 'testText';
        late BuildContext buildContext;
        await tester.pumpWidget(
          Builder(
            builder: (context) {
              buildContext = context;
              return MaterialAppWrapper(
                widgets: (context) => [
                  CustomButton(type: .simple, onPressed: () {}, text: testText),
                ],
              );
            },
          ),
        );
        final color = switch (MediaQuery.platformBrightnessOf(buildContext)) {
          .dark => Color(0xFFC8CDDE),
          .light => Color(0xFF433E36),
        };
        Text text = tester.firstWidget(find.byType(Text));
        expect(text.data, testText, reason: 'Text');
        expect(text.style!.color, color, reason: 'TextColor');
      });
    });
    group('Input', () {
      testWidgets('label', (tester) async {
        final testText = 'testText';
        late BuildContext buildContext;
        await tester.pumpWidget(
          Builder(
            builder: (context) {
              buildContext = context;
              return MaterialAppWrapper(
                widgets: (context) => [
                  CustomInput(controller: .new(), label: testText),
                ],
              );
            },
          ),
        );
        final color = switch (MediaQuery.platformBrightnessOf(buildContext)) {
          .dark => Color(0xFFB4BAC6),
          .light => Color(0xFF7A726A),
        };
        Text text = tester.firstWidget(find.byType(Text));
        expect(text.data, testText, reason: 'LabelText');
        expect(text.style!.color, color, reason: 'LabelTextColor');
      });
      testWidgets('error', (tester) async {
        final testText = 'testText';
        late BuildContext buildContext;
        await tester.pumpWidget(
          Builder(
            builder: (context) {
              buildContext = context;
              return MaterialAppWrapper(
                widgets: (context) => [
                  CustomInput(controller: .new(), error: testText),
                ],
              );
            },
          ),
        );
        final color = switch (MediaQuery.platformBrightnessOf(buildContext)) {
          .dark => Color(0xFFF27872),
          .light => Color(0xFFE06355),
        };
        Text text = tester.firstWidget(find.byType(Text));
        expect(text.data, testText, reason: 'ErrorText');
        expect(text.style!.color, color, reason: 'ErrorTextColor');
      });
    });
    group('PasswordInput', () {
      testWidgets('label', (tester) async {
        final testText = 'testText';
        late BuildContext buildContext;
        await tester.pumpWidget(
          Builder(
            builder: (context) {
              buildContext = context;
              return MaterialAppWrapper(
                widgets: (context) => [
                  CustomPasswordInput(controller: .new(), label: testText),
                ],
              );
            },
          ),
        );
        final color = switch (MediaQuery.platformBrightnessOf(buildContext)) {
          .dark => Color(0xFFB4BAC6),
          .light => Color(0xFF7A726A),
        };
        Text text = tester.firstWidget(find.byType(Text));
        expect(text.data, testText, reason: 'LabelText');
        expect(text.style!.color, color, reason: 'LabelTextColor');
      });
      testWidgets('error', (tester) async {
        final testText = 'testText';
        late BuildContext buildContext;
        await tester.pumpWidget(
          Builder(
            builder: (context) {
              buildContext = context;
              return MaterialAppWrapper(
                widgets: (context) => [
                  CustomPasswordInput(controller: .new(), error: testText),
                ],
              );
            },
          ),
        );
        final color = switch (MediaQuery.platformBrightnessOf(buildContext)) {
          .dark => Color(0xFFF27872),
          .light => Color(0xFFE06355),
        };
        Text text = tester.firstWidget(find.byType(Text));
        expect(text.data, testText, reason: 'ErrorText');
        expect(text.style!.color, color, reason: 'ErrorTextColor');
      });
    });
  });
}
