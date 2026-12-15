import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'prewarming_token.zorphy.dart';

///Class that represents the Prewarming Token returned by [PlatformChromeSafariBrowser.prewarmConnections].
@ZorphyEntity(principalKey: #id)
abstract class $PrewarmingToken {
  ///Prewarming Token id.
  String get id;
}
