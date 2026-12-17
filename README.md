# 胡云亮 · 数据资产导论作业链接导航

来源：金山文档《数据资产导论-24城规.dbt》中"胡云亮"一行（学号 202415012235）的全部链接。

## 内容

- `index.html` — GitHub Pages 导航首页，按 7 类整理全部 23 条链接，点击可直接打开。
- `胡云亮链接清单.md` — 逐字段的链接明细表。

共 23 条表格链接（去重后 19 个不同资源），分为：东苑食堂三维模型、数据采集工具、校园三维案例调研、手势识别小应用、南阳街调研、其他作业、截图（签名链接可能过期）。

## 部署方式

用仓库内的 `push.sh` 一键创建仓库、推送并开启 GitHub Pages：

```bash
export GITHUB_USER="你的GitHub用户名"
export GITHUB_TOKEN="你的Personal Access Token"
REPO_NAME=data-assets-links bash push.sh
```

令牌需要 **repo** 权限（classic token 勾选 `repo`，或 fine-grained token 给 Contents: read/write + Pages: write + Metadata: read）。

部署后访问：`https://<用户名>.github.io/<仓库名>/`
