# glance-list-strip

Glance List 总览组件（Letterboxd Featured Lists 式横排拼条）—— 一个列表一行，
横排封面拼条 + 标题 + 条数，点击展开复用同媒介海报墙（`glance-poster-wall`）。

不绑定业务域：任何「有标题 + 若干封面 + 条数」的列表集合
（喂帧列 `lt/lc/ln/la/lu`）都能套这一套渲染。

## 来源与协议

- 版式源自 Letterboxd Lists 首页的 Featured Lists 横排拼条式样（2026-12-10 对照截图后）。
- 遵循 `lifelog-db-schema` 的 `docs/2026-12-09-glance-ui-design-standard.md`：
  字号只用 `size-h*`、颜色只用语义变量、标题 `h4` / 元信息 `h6`。
- 许可证：MIT。

## 文件

| 文件 | 说明 |
|---|---|
| `list-strip.yml` | 已上线版完整示例（最爱列表，Grafana 数据源） |
| `list-strip-template.txt` | 参数化模板片段（`TITLE / DASH_URL / LISTS` 占位） |
| `list-strip.css` | `.lifelog-list-*` 样式（并入 `theme.custom-css-file`） |
| `sql/example-lists.sql` | 中性列序示例（业务查询放数据仓库） |

## 数据契约

```text
POST {Grafana}/api/ds/query
→ results.<LISTS>.frames[0].data.values = [titles[], c0[], c1[], c2[], c3[], c4[], counts[], authors[], urls[]]
  c0[]..c4[]: 拼条前 5 张封面 URL（始终 5 张，不扩到 10），各自一列（空串在模板中跳过该格）；Glance FuncMap 无 splitList/seq，逗号拼串不可用
  counts[]: 条目数；authors[]: 作者/来源（可空）；urls[]: 展开目标（页面/锚点/外链）
```

展开目标即海报墙：总览只负责「点哪条」，墙面渲染复用 `glance-poster-wall`，不重复实现。
封面真源在数据底座 `core.asset`（经 `serving.work_cover`），业务域查询请放各自数据仓库。

## 快速接入

1. 复制 `list-strip-template.txt`，把 `TITLE/DASH_URL/LISTS`
   换成你的值（`LISTS` 必须与 `refId` 和模板里的 `results.*` 路径一致）。
2. 需要 Bearer Token 时把 `Authorization` 头换成你的 `${YOUR_TOKEN}`。
3. 把 `list-strip.css` 内容并入 Glance 的 `theme.custom-css-file`。
4. 粘进 `glance.yml` 的对应页面 `columns[].widgets`（或 group 子标签内作为总览层），并保留 `frameless: true`（boardless：去掉 widget 边框/底板）。

## 设计原则（与 lifelog 四层结构对齐）

- **总览与墙分离**：本组件只做“浏览入口”（拼条+标题+条数），展开后的墙归 `glance-poster-wall`。
- **行高恒定**：标题/元信息 `min-height` 占位，有无值都不塌陷。
- **派生只读**：数值来自你查询提供的派生结果，组件本身不查原始层、不写东西。
