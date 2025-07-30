# Razorpay SDK required keep rules
-keep class com.razorpay.** { *; }
-keep class org.json.** { *; }
-dontwarn com.razorpay.**

# Add this if R8 complains about these missing annotations
-keep class proguard.annotation.Keep { *; }
-keep class proguard.annotation.KeepClassMembers { *; }
