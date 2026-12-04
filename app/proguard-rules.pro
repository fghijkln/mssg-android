# R8 / ProGuard 规则（release 构建）
#
# 本应用的核心是三层桥：JS（WebView 页面）↔ ApiBridge（Java）↔ Python（Chaquopy）。
# 其中两条边是按名字反射调用的，R8 改名或裁剪只会在运行时暴露，编译期毫无感觉，
# 所以桥相关的类一律整类保留；其余代码照常收缩优化。

# ApiBridge：被 JS 经 @JavascriptInterface 按名调用（注册名 MssgApi），
# 也被 Python 经 Chaquopy 反射回调（例如 mssg_api.py 里的 bridge.cfFetchSync(...)），
# 且启动时实例本身会被传进 Python。整个类连同全部成员保留。
-keep class com.mssg.app.ApiBridge { *; }

# 兜底：任何类里带 @JavascriptInterface 的方法都不许改名或裁剪。
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# Chaquopy 运行时：Java↔Python 桥接全靠反射，整体保留。
-keep class com.chaquo.python.** { *; }
