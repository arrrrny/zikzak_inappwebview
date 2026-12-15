import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'android_resource.zorphy.dart';

///Class that represents an Android resource file.
@ZorphyValue()
abstract class $AndroidResource {
  ///Android resource name.
  ///
  ///A list of available `android.R.drawable` can be found
  ///[here](https://developer.android.com/reference/android/R.drawable).
  ///
  ///A list of available `android.R.anim` can be found
  ///[here](https://developer.android.com/reference/android/R.anim).
  ///
  ///A list of available `androidx.appcompat.R.anim` can be found
  ///[here](https://android.googlesource.com/platform/frameworks/support/+/HEAD/appcompat/appcompat/src/main/res/anim/)
  ///(abc_*.xml files).
  ///In this case, [defPackage] must match your App Android package name.
  String get name;

  ///Optional default resource type to find, if "type/" is not included in the name.
  ///Can be `null` to require an explicit type.
  ///
  ///Example: "anim"
  String? get defType;

  ///Optional default package to find, if "package:" is not included in the name.
  ///Can be `null` to require an explicit package.
  ///
  ///Example: "android" if you want use resources from `android.R.`
  String? get defPackage;



}

/// The Android resource factories, as top-level functions: zorphy v3 does not
/// forward an archetype's static members onto the generated class.
AndroidResource androidResourceAnim({
  required String name,
  String? defPackage,
}) => AndroidResource.fromTrusted(
  name: name,
  defType: "anim",
  defPackage: defPackage,
);

AndroidResource androidResourceLayout({
  required String name,
  String? defPackage,
}) => AndroidResource.fromTrusted(
  name: name,
  defType: "layout",
  defPackage: defPackage,
);

AndroidResource androidResourceId({
  required String name,
  String? defPackage,
}) => AndroidResource.fromTrusted(
  name: name,
  defType: "id",
  defPackage: defPackage,
);

AndroidResource androidResourceDrawable({
  required String name,
  String? defPackage,
}) => AndroidResource.fromTrusted(
  name: name,
  defType: "drawable",
  defPackage: defPackage,
);
