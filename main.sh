aapt2="$ANDROID_SDK_ROOT/build-tools/36.0.0/aapt2"
androidjar="$ANDROID_SDK_ROOT/platforms/android-36/android.jar"
d8="$ANDROID_SDK_ROOT/build-tools/36.0.0/d8"
zipalign="$ANDROID_SDK_ROOT/build-tools/36.0.0/zipalign"
apksigner="$ANDROID_SDK_ROOT/build-tools/36.0.0/apksigner"

if [ -f "debug.keystore" ]; then
    echo "Keystore File Found!"
else
    echo "Keystore File Not Fount! Generate it using `sh gen_keys.sh`"
fi

rm -rf build
mkdir build build/res build/dex

$aapt2 compile --dir ./src/res -o ./build/res

$aapt2 link -I $androidjar --manifest ./src/AndroidManifest.xml --min-sdk-version 24 --target-sdk-version 36 --java ./build ./build/res/*.flat -o ./build/app-unsigned.apk

javac -classpath $androidjar -d ./build/classes ./src/com/helloworld/MainActivity.java  ./build/com/helloworld/R.java

$d8 --lib $androidjar --output ./build/dex/classes.zip ./build/classes/com/helloworld/*

unzip -o ./build/dex/classes.zip -d ./build/dex
rm ./build/dex/classes.zip

zip -u -j ./build/app-unsigned.apk ./build/dex/classes.dex

$zipalign -p 4 ./build/app-unsigned.apk ./build/app-aligned.apk

$apksigner sign --ks debug.keystore --ks-key-alias androiddebugkey --out ./build/app.apk ./build/app-aligned.apk

adb install -r ./build/app.apk