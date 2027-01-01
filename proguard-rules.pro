# Capacitor 反射类保留
-keep class com.getcapacitor.** { *; }
-keep class capacitor.** { *; }

# 保留 JavaScript 桥接接口
-keepclassmembers class * {
    @com.getcapacitor.PluginMethod <methods>;
}

# 保留应用入口（防止被混淆）
-keep class cn.trae.chuxian.** { *; }

# WebView 类
-keep class android.webkit.** { *; }
