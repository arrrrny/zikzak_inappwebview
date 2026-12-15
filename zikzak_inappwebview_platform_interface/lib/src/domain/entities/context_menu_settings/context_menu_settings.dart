import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'context_menu_settings.zorphy.dart';

///Class that represents available settings used by [ContextMenu].
@ZorphyValue()
abstract class $ContextMenuSettings {
  const $ContextMenuSettings({this.hideDefaultSystemContextMenuItems = false});

  ///Whether all the default system context menu items should be hidden or not. The default value is `false`.
  final bool hideDefaultSystemContextMenuItems;
}