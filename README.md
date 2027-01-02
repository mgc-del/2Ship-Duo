<img src="Icon.png" width="88" alt="">

# Majora's Mask for iPhone Duo

**Unofficial · iOS 15+ · ARM64 · Beta 2**

Play The Legend of Zelda: Majora's Mask on iPhone Duo with this dual-screen iOS port of 2Ship2Harkinian (2Ship). The unsigned IPA uses an `mm.o2r` file you create from your own supported Nintendo 64 ROM.

Turn the phone upright to see gameplay and the dashboard together, or sideways for full-screen play. Adjust swipe camera sensitivity independently of your controller. The game pauses automatically when you switch apps.

<p align="center">
  <a href="Gameplay.png"><img src="Gameplay.png" width="49%" alt="Landscape gameplay on the Duo"></a>
  <a href="Portrait.png"><img src="Portrait.png" width="24%" alt="Portrait dual-screen layout on the Duo"></a>
  <a href="Swapped.png"><img src="Swapped.png" width="24%" alt="Portrait with screen order reversed"></a>
</p>

*Landscape and both portrait screen orders on the Duo, captured from a development build.*

## Install on your device

**[Download unsigned IPA](https://github.com/mgc-del/2Ship-Duo/releases/download/v0.1.0-beta.2/2Ship-Duo-v0.1.0-beta.2-unsigned.ipa)** · [SHA-256 checksum](https://github.com/mgc-del/2Ship-Duo/releases/download/v0.1.0-beta.2/SHA256SUMS.txt)

Sign the IPA before sideloading. Back up existing saves first. The packaged IPA passed static checks and temporary signing, but a fresh install has not been tested. Early gameplay testing used a development build.

For a local build, follow [BUILD.md](BUILD.md). The Home Screen label is **Majora's Mask**.

1. Use [2 Ship 2 Harkinian](https://github.com/HarbourMasters/2ship2harkinian) on a computer to generate `mm.o2r` from your own supported ROM.
2. Sign and sideload the IPA. Transfer `mm.o2r` to Files.
3. Tap **Import mm.o2r** on first launch. The included `2ship.o2r` is the port’s support archive. You need both files.

Use your own signing setup. [Back up before updating](UPDATING.md).

## On the Duo

- Load a save, then rotate upright. Use **Settings → Video → Dual Screen** to switch the order.
- In **Settings → Touch Controls**, choose **Swipe** for Touch Free Look. Swipe sensitivity defaults to 110% and can be adjusted separately from the controller.
- Switching apps pauses gameplay. Save manually before closing the app.

Some map and HUD crops vary by scene. A brief audio stutter is possible on resume. High frame rates depend on your device. [Controls and audio notes](CONTROLS.md).

## Beta coverage

The development build was tried in early gameplay on one device. Fresh-device setup, later areas, long sessions and thermal behavior still need testing. [Report a problem](REPORTING.md).

## Source and credits

Built on [Harbour Masters](https://github.com/HarbourMasters/2ship2harkinian), [Waterdish’s Android port](https://github.com/Waterdish/2ship2harkinian-Android), [Linkzenic’s ports and dashboard](https://github.com/linkzenic/2ship2harkinian-Ports/tree/39de97efda41e123044d74546795a1d655ead285) and [libultraship](https://github.com/linkzenic/libultraship/tree/36f25dcb091df777d677faf35b04e84ae957ccdf). The Duo patches adapt dashboard presentation and input for iOS and adjust Metal rendering, audio timing and app lifecycle behavior. [HUD artwork credits](HUD-CREDITS.md) · [libultraship license](LICENSE-libultraship).

Run `bash prepare.sh` for the pinned source and patches. See [BUILD.md](BUILD.md).

The upstream game port uses [CC0](LICENSE). See the separate dependency license and [third-party notices](THIRD_PARTY.txt). This is an independent community project. Nintendo and the upstream teams do not sponsor or maintain this release.

Game imagery and names belong to their respective owners. The code license does not grant rights to the artwork.

## More Zelda projects for iPhone Duo

[Wind Waker HD](https://github.com/mgc-del/WindWakerHD-Duo) · [Twilight Princess](https://github.com/mgc-del/Dusklight-Duo)
