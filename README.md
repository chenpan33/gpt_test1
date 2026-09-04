# TravelGuideApp

一个以**旅行攻略**为核心的 iOS 应用原型，支持两种主要 UI 模式：

1. **笔记模式（Markdown）**
   - 用于收集和整理旅行信息。
   - 支持标题结构、待办事项、行程分段。
   - 每个地点可绑定地图链接（如 Apple Maps/Google Maps URL）。

2. **地图模式（Map）**
   - 在地图上展示所有已收录地点。
   - 对每个地点显示浓缩信息：时间安排、简评、优先级。
   - 支持按当天路线查看和规划（先后顺序）。

## 目录结构

- `TravelGuideApp/App`: 应用入口
- `TravelGuideApp/Models`: 旅行数据模型
- `TravelGuideApp/ViewModels`: 状态与业务逻辑
- `TravelGuideApp/Views`: 笔记模式、地图模式、主切换界面

## MVP 功能

- 笔记模式：
  - Markdown 文本编辑
  - 绑定地点（名称、经纬度、地图链接）
- 地图模式：
  - 地图标注展示
  - 地点卡片显示时间和评价摘要
- 行程：
  - 简单按天/按顺序组织地点

## 下一步建议

- 接入持久化（SwiftData/Core Data）
- 增加路线规划（MapKit Directions）
- 增加离线包（地图切片 + Markdown 缓存）
- 增加分享导出（Markdown/PDF）
