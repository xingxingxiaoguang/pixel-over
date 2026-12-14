# PixelOver 的像素工序与取舍

[官网](https://pixelover.io/)和[公开手册](https://docs.pixelover.io/manual/installation_and_update/)展示操作。核对的 macOS 演示包为 0.19.4.1，随包相机工程保存版本为 0.19.4。以下区分样例实测、公开操作和 Atelier 可尝试的做法。网页演示不能证明桌面渲染算法。

## 与实际创作有关的机制

| 工序 | PixelOver 中可观察的机制 |
| --- | --- |
| 输入形体与设定尺度 | OBJ/VOX 作单网格，glTF/GLB 等作场景，可含骨骼和动作。3D 模型在像素画框里缩放，作者要给各角度和动作留手脚余量。FBX 和 BLEND 依赖外部转换。 [导入](https://docs.pixelover.io/manual/import/) · [3D 入门](https://docs.pixelover.io/tutorials/first_steps3d/) |
| 材质与颜色集合 | 导入材质后可改底色、纹理、ORM、UV、光照方式和索引/抖色。主动导入为可编辑材料会脱离原文件同步。共享材质可显式拆为单用。层级索引将当前颜色映射到有限色组，Match Indexation 按色槽换表。 [材质](https://docs.pixelover.io/tutorials/material_editing/) · [索引色](https://docs.pixelover.io/tutorials/use_indexation/) |
| 逻辑帧颜色和线 | 外线画在透明覆盖外，内线画在覆盖内。还可按指定颜色边界、法线夹角或深度差取线。索引色和抖色控制色簇过渡，随包七张重复阈值图含 Bayer 2/4/8 和方向线纹。Polish 与 Denoising 清短边和孤立噪点。 [实时效果](https://docs.pixelover.io/manual/shader/) · [渐变与抖动案例](https://docs.pixelover.io/tutorials/gradients_and_dithering/) |
| 局部作用域和最后几笔 | 对象着色、层着色、混合、裁剪遮罩让角色和场景获得不同效果，也能做光斑或可动遮罩。对照视图可分别查看无效果、合成、法线与深度。绘图作用于层或 2D 图像，Aseprite 文件可逐层导入并在外部保存后重读图像。 [局部效果](https://docs.pixelover.io/tutorials/object_shaders_and_blending/) · [对照视图](https://docs.pixelover.io/manual/project_page/#view-type-and-comparison) · [绘图](https://docs.pixelover.io/tutorials/drawing/) · [Aseprite 往返](https://docs.pixelover.io/tutorials/aseprite_workflow/) |
| 相机、运动和明暗 | 相机取景后才应用层效果，原画布和实际出图可切换。支持 2D 和正交 3D 相机整像素移动。分层相机做视差，切换相机是离散动作。八向教程区分随相机变化的层方向光与固定 3D 灯。 [相机](https://docs.pixelover.io/tutorials/cameras/) · [八向角色灯光](https://docs.pixelover.io/tutorials/sprite_sheet_8_directions/#set-up-the-camera) |
| 纯 2D 与 HD2D | 点光和方向光可照亮 2D 图像，法线图给表面起伏，遮挡体单独负责投影，最后可索引色或抖色。3D Image 接手绘色图和深度图，可指定背面及法线以做有限旋转。 [2D 灯光与法线](https://docs.pixelover.io/tutorials/lights_and_normal_maps/) · [深度位移](https://docs.pixelover.io/tutorials/depth_displacement/) |
| 引擎交付 | 一次发布方向与动作矩阵，也能分层，另导法线和深度。可用定格图集及 JSON 进入 Godot、Unity 或 Aseprite。项目示例以定画框/对齐保证切帧。 [导出说明](https://docs.pixelover.io/manual/export/) |

## 画面、颜色和局部精修

PixelOver 在同一个对象上让作者轮换看无效果、最终图、法线和深度，并把单对象效果与图层效果分别放到可选中的拥有者上。教程让背景、地形和角色保持各自的处理，将某个轮廓或遮罩作为单独的创作选择。这个设计把发现、归因和试改放在同一上下文。 [视图比较](https://docs.pixelover.io/manual/project_page/#view-type-and-comparison) · [对象效果及遮罩](https://docs.pixelover.io/tutorials/object_shaders_and_blending/)

细黑线可能来自遮挡深度、法线夹角、材质接缝或人工补笔。可以在固定取景下逐项开关，试着从“窗套发黑”定位来源、只改窗套，并保留使用同一材质的门框。

Match Indexation 把颜色归类与显示配色拆开。水纹示例用八个蓝色位置标出循环顺序，最终显示色由第二组颜色决定。树冠示例则在两个配色之间按位置插值。从成图无法分离抖色、形变和调色各自的贡献。 [索引与配色匹配](https://docs.pixelover.io/tutorials/use_indexation/) · [水纹循环](https://docs.pixelover.io/tutorials/color_cycling/) · [树冠配色](https://docs.pixelover.io/tutorials/gradients_and_dithering/#animate-palettes)

在同一候选上分开尝试共享配色、本地替换和指定方向的精修。用相同 RGB、不同材料角色的物件验证改动范围。改形后检查画片的宿主、挂点、遮挡和裁区，未能重新对齐时明确交还作者。

公开演示让手绘 2D 剑跟随 3D 手骨。跨维关系按画面投影选择性复制位置、旋转和比例，局部偏移交给容器子节点。编辑者可只跟随位置和角度以保留手绘比例。Aseprite 示例显示另一条输入路径，可分层导入和更新画面，但重载不会重建动作，插入下方层还可能改变按层号绑定的对象。Bezier 示例则维持可修改的形状，再按目标像素宽度落图。这三例共同支持手绘输入、挂接关系、采样和输出各自拥有语义。 [2D 剑与 3D 手骨](https://docs.pixelover.io/tutorials/copy_transform/#attach-a-2d-sprite-to-a-3d-bone) · [Aseprite 重载](https://docs.pixelover.io/tutorials/aseprite_workflow/#keep-drawing-in-aseprite) · [矢量形状与像素线](https://docs.pixelover.io/tutorials/bezier_shapes_and_lines/)

## 桌面演示包的复核

对 0.19.4.1 macOS demo 的 PCK 解包和 390 个 `.gdc` 反编译确认，3D 骨骼预览走的是实时管线，不是导出时逐顶点离散化。核心结论是：骨骼仍为浮点蒙皮，稳定来自采样格，而非骨骼取整。

3D 层默认 `pixel_size = 1/32`（32 像素每米，项目设置可改）。正交相机高度为 `max(0.1, 画幅长边 × pixel_size) / max(zoom, 0.01)`，因此一个屏幕像素对应 `pixel_size / zoom` 世界单位。相机只在正交且开启 `camera_pixel_snap` 时吸附 origin 的 x/y：

```text
step = pixel_size / zoom
x = floor(dot(origin, right) / step + 0.5 + 0.001) * step
y = -floor(-dot(origin, up) / step + 0.5 + 0.001) * step
```

z 和相机基向量保持浮点；透视相机不吸附。2D 相机还会把最终 view origin 再吸附一次。动画播放位置按 `snapped(position, 1/fps)` 量化；逐轨道的 `step` 是可选项，3D 骨骼示例接近 0，只有 2D 剪纸示例使用 1 px / 0.1 弧度的步进。后处理只做深度排序、空间去噪、alpha 阈值、调色板、抖动和边缘清理，没有历史帧累积或重投影。

因此轮廓仍会随骨骼运动整像素跳变；这套机制消除的是相机亚像素漂移、同帧多次采样和高分辨率缩小带来的闪烁。最小 A/B 复刻在 [采样复刻](../../research/pixelover-repro/README.md)，同场景对比 15 fps 保持、相机整像素和空间清理的效果。

## 怎样区分取整与稳定

某细部在画面中宽 0.6 px，左右边匀速经过 `[0.2, 0.8]`、`[0.6, 1.2]`、`[1.0, 1.6]`。两边取最近整数后，宽度依次为 1、0、1 px。即便这三个姿态提前缓存，第二帧仍会失去覆盖。小于一像素的边缘穿过采样点就可能触发二值覆盖变化，浮点计算精度本身无法决定该留下哪一格。

正交投影中，设密度为 D 像素每米，R、U 是镜头的右轴和上轴，O 是世界锚点，a 是它的完整画幅坐标。点 X 的投影为 `(a.x + D·dot(X−O,R), a.y − D·dot(X−O,U))`。单独比较相机取整、整体平移和不吸附。若将刚体锚点 p 吸附到相位 φ，可按轴取 `floor(p−φ+0.5)+φ`，以同一偏移移动整组。分开取整容易让相连部件脱离。保留未吸附的位置作物理对照。

分别检查细杆、孔洞、透明边和同色遮挡。观察三帧内覆盖先消失再恢复的部位，区分合理的显隐和不需要的跳动。将抖色锚点固定在画幅与固定在物体上分别试验，裁区变化时带回完整画幅偏移。对孤立点去噪时用一格宽提手、标记及负空间做反例。

## 方向图集在 Godot 中的读回

官方 PNG 用等大的图集格。JSON 给出每帧矩形、秒时长、合并时的方向编号和动作范围。教程加载器按动作和方向创建 Godot 的 `SpriteFrames`，用图集矩形引用同一贴图，再用秒时长乘动作 FPS 作为 Godot 的相对帧长度。运动脚本按首向和步距将速度的屏幕角度舍入、环绕并选取方向动作。首向和增量由引擎消费者设置，单凭方向序号还原不了世界轴。 [导出格式](https://docs.pixelover.io/manual/export/#sprite-sheet-json-format) · [官方 Godot 代码](https://docs.pixelover.io/tutorials/sprite_sheets_in_game_engines/)

在 Godot 4.6.2 中以官方 448×496 贴图和重建的 JSON 实跑教程脚本，读到八向、每向八格、单格 56×62。等格示例没有验证不对称裁切后的地面锚点。独立消费时需要用不同裁区的同一物体检查方向和落地位置。
