# Flutter's Gradle plugin supplies the engine/plugin rules. Preserve runtime
# annotations and generic signatures used by serialization and plugin bridges.
-keepattributes RuntimeVisibleAnnotations,RuntimeInvisibleAnnotations,AnnotationDefault
-keepattributes Signature,InnerClasses,EnclosingMethod
