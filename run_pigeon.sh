dart run pigeon \
  --input pigeons/pgw_sdk.dart \
  --dart_out lib/core/pgw_sdk_pigeon.dart \
  --kotlin_out android/src/main/kotlin/com/ccpp/pgw/sdk/flutter/core/PGWSDKPigeon.kt \
  --kotlin_package "com.ccpp.pgw.sdk.flutter.core" \
  --swift_out ios/Classes/Core/PGWSDKPigeon.swift \
#  --java_out android/app/src/main/kotlin/com/ccpp/pgw/sdk/v4/flutter/demo/merchant_demo_app/Pigeon.java \
#  --java_package "com.ccpp.pgw.sdk.flutter.core" \
#  --objc_header_out ios/Runner/pigeon.h \
#  --objc_source_out ios/Runner/pigeon.m \
#  --swift_out ios/Runner/Pigeon.swift \
#  --cpp_header_out windows/runner/pigeon.h \
#  --cpp_source_out windows/runner/pigeon.cpp \
#  --cpp_namespace pigeon
