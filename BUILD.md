# Building from source

Use a Mac with Xcode, the iOS SDK, Git, CMake and Ninja. Check the [pinned upstream release workflow](https://github.com/linkzenic/2ship2harkinian-Ports/blob/39de97efda41e123044d74546795a1d655ead285/.github/workflows/ios-release.yml) for host library requirements.

```sh
bash prepare.sh
cd local/source
cmake -S . -B build-asset-generator -GNinja \
  -DCMAKE_BUILD_TYPE=Release -DBUILD_CROWD_CONTROL=OFF \
  -DBUILD_ARCHIVE_GENERATOR_ONLY=ON \
  -DINCLUDE_MPQ_SUPPORT=OFF \
  -DFETCHCONTENT_QUIET=OFF \
  -DCMAKE_PREFIX_PATH="$(brew --prefix sdl2);$(brew --prefix glew);$(brew --prefix libzip);$(brew --prefix nlohmann-json);$(brew --prefix tinyxml2);$(brew --prefix spdlog)" \
  -DGLEW_ROOT="$(brew --prefix glew)"
cmake --build build-asset-generator --target Generate2ShipOtr --parallel 2
test -s mm/2ship.o2r
DEPLOYMENT_TARGET=15.0 BUNDLE_ID=org.duoports.2ship TWO_SHIP_O2R_PATH="$PWD/mm/2ship.o2r" scripts/build-ios.sh --device
```

The preparation script patches both the port and libultraship. Generate only the port support archive during packaging. Keep the user-generated game archive out of the app bundle. The upstream packager rejects personal paths. Preserve that check.

The preparation script sets the Home Screen name to **Majora's Mask** and uses Icon.png. Sign the resulting app with your own identity for personal use.

## Personal IPA

Back up your saves before installing. Check the bundle ID in Info.plist and configure a distinct identifier in your signer if you want to keep another installation alongside this one. From the same source directory, package a fresh copy for personal use only.

```sh
(
  set -e
  stage="$(mktemp -d)"
  mkdir "$stage/Payload"
  ditto "build-ios-device/mm/Release-iphoneos/2Ship 2 Harkinian.app" "$stage/Payload/2Ship 2 Harkinian.app"
  ditto -c -k --keepParent "$stage/Payload" "$stage/MajorasMask.ipa"
  echo "$stage/MajorasMask.ipa"
)
```

Sign the printed IPA with your sideloading tool. Keep it private. Local builds can embed usernames and build paths.
