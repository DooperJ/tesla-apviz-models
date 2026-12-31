# Tesla 车机 AP 可视化自车模型

> [!IMPORTANT]
> **仅适用于 Intel Atom（MCU2）车机的 Tesla Model 3**（不适用于 AMD Ryzen / MCU3 车机及其他车型）。

> 若为 Model Y（同为 Intel Atom / MCU2）：已有社区适配版，见分支 [`model-y`](https://github.com/torobucks/tesla-apviz-models/tree/model-y)，本仓库现有 Model 3 模型不受影响。

> [!TIP]
> 配套的车机应用：[**MCU2-Model-Manager（车辆模型）**](https://github.com/DooperJ/MCU2-Model-Manager)，可以在车上直接预览、下载和切换这里的模型。

将 Tesla Model 3（Intel Atom 车机）Autopilot 可视化界面中的自车模型替换为其他车辆。目前有两款 1:1 比例的 2026 规则 F1 赛车，**同一时间只能使用其中一款**：

| 编号 | 模型 | 版本 | 车手 |
| --- | --- | --- | --- |
| `rb22` | Red Bull RB22 | v1.3 | 维斯塔潘 #3 |
| `sf26` | Ferrari SF-26 | v1.1 | 汉密尔顿 #44 |

| RB22 | SF-26 |
| --- | --- |
| ![RB22](models/rb22/preview/spin_00.jpg) | ![SF-26](models/sf26/preview/spin_00.jpg) |

本仓库仅提供需要**替换与新增的增量资源文件**，不包含任何 Tesla 原厂资产或二进制文件；使用时需将其合并进你本车原版的 `ap_visualization.zip`。

---

## 仓库结构

```text
.
├── README.md
├── apviz.json                       # 模型清单（名称、版本、适用范围、文件校验值），供车机应用读取
├── docs/format.md                   # 仓库格式，想做自己的模型仓库先看这里
├── tools/                           # 导入成品包、渲染预览图、核对清单
└── models/
    ├── rb22/                        # Red Bull RB22
    │   ├── preview/                 # 预览图
    │   └── resources/               # 内部路径与 ap_visualization.zip 根目录一一对应（共 55 个文件）
    │       ├── .import/             # [新增 5 个] 预编译 S3TC 贴图（隐藏目录，合并时切勿遗漏）
    │       └── Ego/
    │           ├── 3/Model_3.tscn                # [替换] 自车场景装配与动画定义
    │           └── F1/                           # [新增 49 个] 车轮、网格、材质、刹车、脚本与贴图 .import 描述
    └── sf26/                        # Ferrari SF-26，结构与 rb22 相同（共 55 个文件）
```

- 每款模型 **55 个文件**：替换原包 1 个文件，新增 54 个文件，其余原包文件全部保持不变。

---

## 用车机应用切换

推荐使用 [**MCU2-Model-Manager（车辆模型）**](https://github.com/DooperJ/MCU2-Model-Manager)：在车机屏幕上预览、下载和切换模型，不用手动合并文件，显示不正常时自动换回原厂模型。它默认订阅本仓库，安装方法见[它的说明](https://github.com/DooperJ/MCU2-Model-Manager#安装)。

不想装应用，也可以按下文手动安装。

想做自己的模型仓库，按 [仓库格式](docs/format.md) 整理即可被应用订阅。

---

## 模型特性

两款共同点：

- **1:1 真实尺寸**：车长 5.40 m、车宽 1.90 m，自车约 9 万三角面（灯光网格另计）。
- **阴影与开门联动**：行车与驻车状态下地面阴影与轮胎对齐；开门动画（车轮外移）时，轮下阴影跟随车轮移动。
- **光环按实车比例重建**：前支柱与环为连续拱形，后腿平贴在车身托台上。

按各自实车区分的部分：

| | RB22 | SF-26 |
| --- | --- | --- |
| **尾翼** | 中央立柱托举，翼片翻转 160°，停在端板上方 | 执行器在端板内，翼片翻转 155°，停在端板之间 |
| **前轮** | 7 组辐条，碗状轮毂 | 10 组双辐，镂空 |
| **后轮** | 百叶罩盖 | 8 辐封闭轮毂 |
| **车身** | 裸碳侧箱、菱形暗纹、散热百叶 | 锯齿背鳍、气箱小翼、光环小翼、红色后视镜 |

---

## 灯光与动作映射

### 车灯信号

| 原车信号 | F1 模型表现 |
| --- | --- |
| **日行灯（DRL）** | 前翼端板前缘白色 LED 灯条 |
| **大灯 / 示宽灯** | 前翼端板白色灯条 + 地面前照光锥；车尾中央椭圆灯与尾翼双端板暗红常亮 + 尾部地面红光投影 |
| **刹车灯** | 车尾中央椭圆红灯 + 尾翼双端板竖条红灯 + **四轮内部发红发热刹车盘** |
| **转向灯 / 双闪** | 前/侧：左右后视镜外侧琥珀色灯；后：尾翼对应侧端板灯带上段（40%）琥珀色 |
| **前雾灯** | 前翼左右端板下方白光灯 |
| **后雾灯** | 车尾中央灯 + 尾翼双端板红光 **1 Hz 周期脉冲闪烁**（F1 雨灯效果） |
| **倒车灯** | 尾翼双端板灯带下段（21%）冰白色 + 车尾地面冰白色光斑 |

> 尾翼端板灯带同时亮起时，从上到下分层显示：**转向灯（40%）：刹车灯（40%）：倒车灯（20%）**。

### 车身操作

| 原车操作 | F1 模型表现 |
| --- | --- |
| **前备箱开 / 关** | 前翼左右襟翼主动空力偏转（21°） |
| **后备箱开 / 关** | 尾翼上层襟翼主动空力翻转，两款的结构与角度不同（见上表） |
| **四扇车门开 / 关** | 对应车轮向外水平拔出（进站换胎效果），轮下阴影同步跟随；关门复位 |
| **充电** | 充电桩与充电线挂载于车尾左侧机身侧上方（兼容 V4 / V3 / 家充 / 便携充） |
| **车窗 / 后视镜折叠 / 除霜** | 无可见变化（保留原节点防止车机脚本报错） |

---

## 适用前提

- **车机硬件**：**仅限 Intel Atom（MCU2）车机**，不适用于 AMD Ryzen（MCU3）车机。
- **车型**：Tesla Model 3（`load_ego:MODEL_3`，加载 `res://Ego/3/Model_3.tscn`）。
- **轮毂配置**：不限。不管车辆配置的是哪种轮毂，都显示 F1 车轮。
- **车机引擎**：Godot **3.2.2** 运行时的 `ap_visualization.zip`。
  - 已测试的 Model 3 固件及其原包 SHA-256：
    - `2026.26.200.11`：`de19bdb307f9d75a5684745602d7da0356d2a789592e6d827d0462460f74bcce`
    - `2025.45.32.1`：`a2581d407ed84973323ecd858d4871c890270b5e29cbd456a4a6959a6d94d6f7`
  - 其他固件版本：[车辆模型](https://github.com/DooperJ/MCU2-Model-Manager)应用会检查需要的原厂文件是否齐全，并在切换前提醒。手动安装前请务必先做好备份。
- **权限**：需自行具备车机 root SSH 权限（能读写 `/home`、执行 `mount --bind` 及 `sv restart apviz`）。

---

## 安装说明

> [!CAUTION]
> 请务必在**驻车（P 挡）**状态下操作。车机 `/usr` 分区默认只读，**请勿直接覆写原厂文件**，本方案采用 `mount --bind` 无损挂载覆盖，随时可卸载还原。

### 1. 获取原车资产包

从车机复制原版 `/usr/tesla/UI/assets/ap_visualization.zip` 到电脑本地，并记录其 `sha256sum` 校验值（建议顺手保留一份原包备份）。

### 2. 将 `models/rb22/resources/` 合并进原版 `ap_visualization.zip`

下文以 RB22 为例；使用 SF-26 时，把 `rb22` 换成 `sf26` 即可。每次都从**原版**包开始合并，不要把两款叠在一起。

在电脑上基于原版 `ap_visualization.zip` 副本生成新包（例如 `ap_visualization_rb22.zip`），将本仓库 `models/rb22/resources/` 下的所有文件写入 zip 根目录：

- **覆盖** zip 内已有的 2 个文件：
  - `Ego/3/Model_3.tscn`
- **新增** zip 内缺失的 54 个文件：
  - `.import/F1_*.stex`（5 个）
  - `Ego/F1/**`（49 个）
- **保持原样**：原包中其余所有文件与目录不要改动。

合并时请注意以下 3 个关键细节：
1. **不要遗漏隐藏目录 `models/rb22/resources/.import/`**（在 Shell 中使用通配符 `*` 容易漏掉点号开头的目录，建议用 Python `zipfile` 或 `zip -r` 从 `models/rb22/resources/` 目录内部打包合并）。
2. **不要在 zip 根目录多套一层 `resources/`**——新 zip 的根目录应直接包含 `.import/`、`Ego/` 等路径。
3. 合并完成后，校验新 zip 完整性（如 `unzip -t` 或 Python `ZipFile.testzip()` 无错误），并确认总条目数比原包正好增加 **54** 个。

### 3. 上传并 `mount --bind` 生效

1. **上传新包到车机可写目录**（如 `/home/apviz_backup/ap_visualization_rb22.zip`）：
   - 先确认 `/home` 有足够剩余空间（> 200 MB）。
   - 推荐先在车机上 `cp /usr/tesla/UI/assets/ap_visualization.zip /home/apviz_backup/ap_visualization_rb22.zip`，再用 `rsync` 从电脑增量同步，可把实际传输量从 ~125 MB 降到 ~5 MB。
   - 核对车机上新包的 `sha256sum` 与电脑端完全一致，并确保权限为 `root:root 0644`：
     ```bash
     chown root:root /home/apviz_backup/ap_visualization_rb22.zip
     chmod 644 /home/apviz_backup/ap_visualization_rb22.zip
     ```
2. **使用 `mount --bind` 覆盖原厂路径**（不要修改原文件）：
   - 如果之前已经挂载过旧版本，先卸载：
     ```bash
     umount -l /usr/tesla/UI/assets/ap_visualization.zip
     ```
   - 挂载新包：
     ```bash
     mount --bind /home/apviz_backup/ap_visualization_rb22.zip /usr/tesla/UI/assets/ap_visualization.zip
     ```
3. **重启 `apviz` 服务**（只需重启可视化进程，**不要重启整台车机**）：
   ```bash
   sv restart apviz
   ```
   > [!NOTE]
   > 车机重启后 `mount --bind` 会自动失效并恢复原厂模型；如需持久化，需自行在车机启动流程中重新挂载。
4. **检查日志验证加载结果**：
   等待几秒待新进程拉起后，查看最新日志：
   ```bash
   tail -n 100 /var/log/apviz/current
   ```
   - 应能看到新时间戳下的 `Loading ego model:res://Ego/3/Model_3.tscn` 与正常出帧日志（`drawn frames` / `avg frame rate`）；
   - 不应出现 `failed to find ego/model` 或 `Ego/F1` / `.import/F1_` 相关的资源加载报错。

---

## 上车验证建议

- 驻车、行车及两者切换时，阴影是否始终对齐轮胎下方。
- 开关车门时，车轮是否正常复位、轮下阴影是否跟随。
- 刹车、转向、倒车、大灯、雾灯是否与真车状态同步。
- 前/后备箱开关时的前翼、尾翼动作是否正常。
- 充电时充电线与充电桩位置是否正常。
- 实际帧率与流畅度。

---

## 还原原厂

由于全程采用 `mount --bind`、原厂文件未被改动，还原非常安全快捷：

- **立即还原**（无需重启车机）：
  ```bash
  umount -l /usr/tesla/UI/assets/ap_visualization.zip && sv restart apviz
  ```
- **或直接重启车机**：`bind mount` 会自动失效，恢复原厂模型。

---

## 免责声明

- 本项目为个人非商业车迷自制 Mod，仅供学习与技术研究。
- 本项目与 Tesla, Inc.、Red Bull Racing、Scuderia Ferrari 及涂装中出现的任何品牌均无任何官方关联。
- 修改车机系统文件存在风险，操作前请充分理解步骤并自行承担相关后果。
