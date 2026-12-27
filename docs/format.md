# 模型仓库格式

适用于给“车辆模型”车机应用订阅的仓库，GitHub 和 GitLab 都可以。本仓库就是一个例子。

## 目录

```text
README.md
apviz.json                    # 清单，每个模型一项
models/<id>/resources/        # 与原厂包不同的文件，路径与 ap_visualization.zip 内一致（含隐藏的 .import/）
models/<id>/preview/          # spin_00…71.jpg 环绕图（每 5° 一张），shot_*.jpg 状态图，960×600
```

- `<id>`：小写字母和数字，发布后不再改，例如 `rb22`、`sf26`。应用靠它认出是同一个模型。
- 只放 `Ego/` 和 `.import/` 下的文件。不要放完整的 `ap_visualization.zip`、源模型、参考照片或原厂文件。
- 不能删除原厂包里的文件。
- 同一时间只用一个模型，所以各模型在包内可以都用 `Ego/F1/` 这样的路径，不会冲突。
- 版本按 `1.0`、`1.1` 递增。**内容变了就要升版本**，已发布的版本不改内容。
- 下载任何一个模型都会取整个仓库，图片和文件不宜过多。

## `apviz.json` 里手写的部分

```json
{
 "id": "sf26", "name": "F1 SF-26", "version": "1.0", "author": "DooperJ",
 "description": "两句话以内：是什么车，有哪些动作。",
 "changes": "这一版改了什么，一句话。",
 "requires": {
  "cars": ["MODEL_3"], "wheels": ["PINWHEEL_18"],
  "base_sha256": ["de19bdb307f9d75a5684745602d7da0356d2a789592e6d827d0462460f74bcce"]
 },
 "root": "models/sf26/resources", "pictures": "models/sf26/preview",
 "shot_titles": {"shot_flaps": "前后翼"}
}
```

- `base_sha256`：模型是基于哪些原厂包做的。应用只在车机的原厂包与其中一个相同时才允许使用。
- `files`、`preview`、`download_size` 由工具填写，不要手改。

## 导入一个成品包

需要您自己车上的原厂 `ap_visualization.zip` 和 `/usr/bin/godot`，本仓库不提供。渲染预览图还要用到 `Xvfb`、Python 3 和 Pillow。

```sh
# 先在 apviz.json 写好该模型的条目
BASE=<原厂包> GODOT=<车机的 godot> tools/import_model.py . <id> <成品包>
tools/pack.py --check .
```

它从成品包里取出与原厂包不同的文件，渲染预览图，更新清单。成品包缺少原厂文件，或改动了 `Ego/`、`.import/` 以外的文件，会报错。手工改过文件或图片后，运行 `tools/pack.py .` 更新清单。
