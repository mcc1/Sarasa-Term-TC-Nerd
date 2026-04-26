# `Sarasa Term TC Nerd` 字型

## 關於

`Sarasa Term TC Nerd` 是以 [Sarasa Term TC](https://github.com/be5invis/Sarasa-Gothic) 為基底，套上修改過的 [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts) 字型補丁器後合成的字型。專為**正體中文**使用者在**終端機**或**程式碼編輯器**中使用而調整。

整套作法直接 fork 自 [`laishulu/Sarasa-Term-SC-Nerd`](https://github.com/laishulu/Sarasa-Term-SC-Nerd) 的簡體中文版，僅將命名、字型語系與 Material icon 切片做正體化調整。

上游版本：

- Sarasa Term TC：1.0.37
- Nerd Font：3.3.0
- Font Patcher：4.16.1

## 字型特性

- `Sarasa Term TC` 是極少數做到中文與英文 2:1 嚴格對齊的字型，適合寫程式以及中英文混排表格。共 10 個樣式：ExtraLight、ExtraLightItalic、Light、LightItalic、Regular、Italic、SemiBold、SemiBoldItalic、Bold、BoldItalic。
- 合併了 `Nerd Fonts` 全部主流圖示集（Powerline、Font Awesome、Octicons、Devicons、Codicons、Material Design、Weather、Pomicons、IEC、Font Logos 等），適合 Starship、Powerline、lsd、eza、各家 Vim/Neovim/Emacs 主題。
- 對部分符號做縱向拉伸，避免 `Powerline` 條帶高低不一的問題。
- 與原始 `Sarasa Term TC` 共存不衝突。
- 設定了 `OS/2.xAvgCharWidth`，避免某些不支援新版 OS/2 的 Windows 軟體字距異常。
- 加入 `hdmx` 表，改善 Windows 部分情境下的對齊。
- 修正 `OS/2.panose` 與 `post.isFixedPitch`，讓系統正確辨識為等寬字型。
- 字型內部的中文 SFNT name 使用 **`Chinese (Taiwan)`**（lang `0x0404`），家族名稱「**更紗終端書呆黑體-繁**」、樣式名稱使用正體中文（`常規體`、`粗體`、`細斜體` 等）。

## 安裝

- 手動下載安裝：
  - 前往 [release](https://github.com/mcc1/Sarasa-Term-TC-Nerd/releases) 下載
  - 每個 `ttf` 檔是一個字型樣式，`ttc` 檔是所有樣式的合集
- 在主題或編輯器設定中指定 `Sarasa Term TC Nerd` 即可

## 自己重建字型

最簡單的做法是用 Docker（不需 root、不污染主機環境）：

```sh
git clone https://github.com/mcc1/Sarasa-Term-TC-Nerd.git
cd Sarasa-Term-TC-Nerd

# 抓上游 Sarasa Term TC TTF 與 FontPatcher v3.3.0
mkdir -p downloads && cd downloads
wget "$(curl -s https://api.github.com/repos/be5invis/Sarasa-Gothic/releases \
  | jq -r '.[0].assets | map(.browser_download_url) | map(select(test("SarasaTermTC-TTF-[0-9.]+\\.7z"))) | .[0]')"
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.3.0/FontPatcher.zip
cd ..

# 在 ubuntu:24.04 容器裡跑整個流程
docker run --rm -u root \
  -v "$PWD:/work" -w /work \
  ubuntu:24.04 bash /work/scripts/run-build.sh
```

成品會出現在 `sarasa-nerd/`：

```
sarasa-nerd/SarasaTermTCNerd-{ExtraLight,ExtraLightItalic,Light,LightItalic,
                              Regular,Italic,SemiBold,SemiBoldItalic,
                              Bold,BoldItalic}.ttf
sarasa-nerd/SarasaTermTCNerd.ttc
sarasa-nerd/SarasaTermTCNerd.{ttc,ttf}.{7z,tar.gz}
```

不想用 Docker 也可以直接在主機跑，需要 `fontforge`、`python3-fontforge`、`python3-fonttools`、`p7zip`、`unzip`、`python-is-python3`，然後：

```sh
# 解壓 Sarasa Term TC TTF 進 sarasa/
7zr x -osarasa downloads/SarasaTermTC-TTF-*.7z

# 解壓 FontPatcher 到工作目錄
unzip downloads/FontPatcher.zip

# 用我們的 patcher 覆蓋 nerd-fonts 原版的 font-patcher
cp scripts/font-patcher font-patcher
cp scripts/otf2otc.py otf2otc.py
chmod +x font-patcher

bash scripts/build
```

## 與簡體版（laishulu/Sarasa-Term-SC-Nerd）的差異

- 字型家族名：`Sarasa Term SC Nerd` → `Sarasa Term TC Nerd`
- 內部 PostScript：`SarasaTermSCNerd-*` → `SarasaTermTCNerd-*`
- 中文家族名：`更纱终端书呆黑体-简` → `更紗終端書呆黑體-繁`
- SFNT 中文語系：`Chinese (PRC)` (`0x0804`) → `Chinese (Taiwan)` (`0x0404`)
- SubFamily 中譯改為正體：`常规体` → `常規體` 等共 10 條
- Material Design 圖示切片：因 Sarasa Term TC 比 SC 多了約 370 字、超過 SFNT 65535 字符上限，多砍了三段邊緣的 Material range（`F0E8E..F118E`、`F14DE..F165C`、`F19E8..F19FD`，共 ~1174 個圖示），其餘 Material 範圍與所有 Powerline / Font Awesome / Octicons / Devicons / Codicons / Weather / Pomicons / IEC / Font Logos 都保留

## 致謝

- [be5invis/Sarasa-Gothic](https://github.com/be5invis/Sarasa-Gothic) — 基底中文字型
- [ryanoasis/nerd-fonts](https://github.com/ryanoasis/nerd-fonts) — Nerd Fonts 圖示集與 patcher
- [laishulu/Sarasa-Term-SC-Nerd](https://github.com/laishulu/Sarasa-Term-SC-Nerd) — 整個 patcher 客製方法、hdmx/xAvgCharWidth 後處理、Material 切片策略都來自此專案
