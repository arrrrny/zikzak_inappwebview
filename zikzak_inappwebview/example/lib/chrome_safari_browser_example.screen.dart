import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:zikzak_inappwebview/zikzak_inappwebview.dart';

import 'main.dart';

class MyChromeSafariBrowser extends ChromeSafariBrowser {
  @override
  void onOpened() async {
    debugPrint("ChromeSafari browser opened");
  }

  @override
  void onCompletedInitialLoad(didLoadSuccessfully) {
    debugPrint("ChromeSafari browser initial load completed");
  }

  @override
  void onClosed() {
    debugPrint("ChromeSafari browser closed");
  }
}

class ChromeSafariBrowserExampleScreen extends StatefulWidget {
  final ChromeSafariBrowser browser = MyChromeSafariBrowser();

  ChromeSafariBrowserExampleScreen({super.key});

  @override
  State<ChromeSafariBrowserExampleScreen> createState() =>
      _ChromeSafariBrowserExampleScreenState();
}

class _ChromeSafariBrowserExampleScreenState
    extends State<ChromeSafariBrowserExampleScreen> {
  @override
  void initState() {
    rootBundle.load('assets/images/flutter-logo.png').then((actionButtonIcon) {
      if (defaultTargetPlatform == TargetPlatform.android) {
        widget.browser.setActionButton(
          ChromeSafariBrowserActionButton(
            id: 1,
            description: 'Action Button description',
            icon: actionButtonIcon.buffer.asUint8List(),
            onClick: (url, title) {
              debugPrint('Action Button 1 clicked!');
              debugPrint(url.toString());
              debugPrint(title);
            },
          ),
        );
      }
    });

    widget.browser.addMenuItem(
      ChromeSafariBrowserMenuItem(
        id: 2,
        label: 'Custom item menu 1',
        image: UIImage.fromTrusted(systemName: "sun.max"),
        onClick: (url, title) {
          debugPrint('Custom item menu 1 clicked!');
          debugPrint(url.toString());
          debugPrint(title);
        },
      ),
    );
    widget.browser.addMenuItem(
      ChromeSafariBrowserMenuItem(
        id: 3,
        label: 'Custom item menu 2',
        image: UIImage.fromTrusted(systemName: "pencil"),
        onClick: (url, title) {
          debugPrint('Custom item menu 2 clicked!');
          debugPrint(url.toString());
          debugPrint(title);
        },
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ChromeSafariBrowser")),
      drawer: myDrawer(context: context),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await widget.browser.open(
              url: WebUri("https://flutter.dev/"),
              settings: ChromeSafariBrowserSettings.fromTrusted(
                shareStateWire: CustomTabsShareState.SHARE_STATE_OFF,
                isSingleInstance: false,
                isTrustedWebActivity: false,
                keepAliveEnabled: true,
                startAnimationsWire: [
                  AndroidResource.fromTrusted(
                    name: "slide_in_left",
                    defType: "anim",
                    defPackage: "android",
                  ),
                  AndroidResource.fromTrusted(
                    name: "slide_out_right",
                    defType: "anim",
                    defPackage: "android",
                  ),
                ],
                exitAnimationsWire: [
                  AndroidResource.fromTrusted(
                    name: "abc_slide_in_top",
                    defType: "anim",
                    defPackage: "wtf.zikzak.zikzak_inappwebviewexample",
                  ),
                  AndroidResource.fromTrusted(
                    name: "abc_slide_out_top",
                    defType: "anim",
                    defPackage: "wtf.zikzak.zikzak_inappwebviewexample",
                  ),
                ],
                dismissButtonStyleWire: DismissButtonStyle.CLOSE,
                presentationStyleWire: ModalPresentationStyle.OVER_FULL_SCREEN,
              ),
            );
          },
          child: const Text("Open Chrome Safari Browser"),
        ),
      ),
    );
  }
}
