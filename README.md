# Xinyang Liao · Academic Homepage

个人学术主页，使用原生 HTML 和 CSS，可直接由 GitHub Pages 托管。

## 本地预览

在仓库根目录运行：

```bash
python3 -m http.server 8000 --bind 127.0.0.1
```

打开 <http://127.0.0.1:8000/>。如果服务运行在远程服务器上，先在自己的电脑建立 SSH 端口转发：

```bash
ssh -N -L 8000:127.0.0.1:8000 USER@SERVER
```

本地预览不需要上传代码，端口被占用时可换用其他空闲端口。

## 文件结构

| 位置 | 用途 |
| --- | --- |
| `index.html` | 简介、动态、论文、教育经历、奖项及联系方式 |
| `style.css` | 页面布局和响应式样式 |
| `figure/` | 网站头像 `portrait.png` 和论文示意图 |
| `cv/src/resume-en.tex` | 英文单页 CV 的全部内容 |
| `cv/template/resume.cls` | CV 字体、版式和链接设置 |
| `cv/resume-en.pdf` | 网站链接的英文单页 CV |
| `cv/build/` | 被 Git 忽略的编译中间文件 |
| `cv/LICENSE` | 简历模板的 MIT 许可证 |
| `.nojekyll` | GitHub Pages 静态文件标记 |

## 更新 CV

英文简历包含教育背景、论文和实习经历。版式参考 [Tianle Gu 的简历](https://carol-gutianle.github.io/assets/pdf/Tianle_Gu_Tsinghua_LLM_Safety.pdf)，采用 Letter 纸张和 Charter 字体。

编译需要 GNU Make、pdfLaTeX 和 TeX Live 提供的 `charter`、`fontenc`、`geometry`、`xcolor`、`tabularx`、`enumitem`、`titlesec`、`needspace`、`hyperref` 宏包。在仓库根目录运行以下命令。

```bash
make -C cv       # 编译英文单页 PDF
make -C cv clean # 清理中间文件，保留最终 PDF
```

也可以进入 `cv/` 运行 `make` 或 `make en`。Makefile 运行两次 pdfLaTeX，成功后才会更新网站使用的 PDF。

发布前检查主页的 CV 链接和 PDF 的单页排版，核对联系方式、作者顺序、共同贡献标记、成果状态和超链接。实习起始日期未提供，暂不填写。
