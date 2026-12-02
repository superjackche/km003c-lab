# KM003C Lab

KM003C Lab is a desktop workbench for the ChargerLAB POWER-Z KM003C USB-C power meter. It shows live voltage, current, and power on a shared time axis. Place the pointer on a curve to compare the three readings at the same instant.

## Install and use

1. Download the macOS Apple Silicon ZIP from [Releases](https://github.com/superjackche/km003c-lab/releases) and extract `KM003C Lab.app`. The first release is ad-hoc signed. macOS may require an [explicit approval in Privacy & Security](https://support.apple.com/guide/mac-help/mh40616/mac).
2. Plug the meter's dedicated HID port into the Mac using a USB data cable. Choose **Start capture** to begin streaming. The measurement ports carry the charger and load.
3. Use **Record to file** for a longer session, or **Recordings → Export Buffer** for the samples currently retained in memory. Choose CSV or Parquet in the Recordings tab.
4. Use **View → 简体中文** to switch the main controls to Chinese. Protocol fields and some inherited screens retain English labels.

The USB PD tab shows captured negotiation and the Recordings tab can load meter-stored recordings. The Firmware tab reuses upstream firmware handling. A firmware update erases the running application, so review the device, package, and backup options before confirming. The initial GUI release was tested for connection, capture, and export on a KM003C hardware 2.5 running firmware 2.0.7. See the release notes for the exact verification scope.

## 中文使用

通过仪表的 HID 联机口接入 Mac，在「视图」切换「简体中文」，然后点击「开始采样」。电压、电流和功率共用时间轴。把指针放到曲线上，可以查看同一采样点的三项读数。需要全程保存时选择「开始录制」，需要保存当前缓冲区时到「记录」选择「导出曲线」。CSV 和 Parquet 都可选择。

## Build and contribute

The development repository and CI live on [Forgejo](https://git.wenhaoche.com/jack/km003c-lab). GitHub distributes the public source and releases and accepts [issues](https://github.com/superjackche/km003c-lab/issues) and pull requests. See [CONTRIBUTING.md](CONTRIBUTING.md) for the test and release commands.

KM003C Lab is based on [km003c-rs at 862b957](https://github.com/okhsunrog/km003c-rs/tree/862b957bd09d1c5dcd6b5a5728d5460195f7e6d1). Its protocol, recording, charts, and firmware maintenance are reused here. The Chinese control layout and simultaneous readout are inspired by [KM003C Workbench](https://github.com/weixunkkkkk/km003c-workbench-macos). Code is available under MIT or Apache-2.0. The bundled Chinese font subset is under the [SIL Open Font License](assets/fonts/OFL.txt).
