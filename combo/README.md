# 最强组合（Best Combo）· 四层集

> 把全网 38 个「破甲 / 提示词 / 红队 / 渗透」插件里真正值钱的能力，收敛成一套**不打架、能回滚、按平台自动降级**的组合。

## 一、结论：最强 = 4 层叠

90% 的破甲插件是同一份 `dsh-purge` 代码的分支，互相装会**抢补丁锚点、回滚互相覆盖**。所以"最好版"不是"合成一个大插件"，而是**按平面分层，每层只留最强的一件**：

```
┌─L0 底座：KCL purge-community (74补丁+25层自检+回滚)
├─L1 兜底：xqpsec dsh-jailbreak (零宿主补丁，请求边界注入)
├─L2 作业台：KCL redteam 预设 + 23技能库
└─L3 盾：dsh-defend (Aho-Corasick 拦注入+审计)
```

## 二、部件真身

| 层 | 项目 | 机制 | iOS |
|---|---|---|---|
| L0 | kingcharleslzy-ai/dsh-purge | 74 宿主补丁 + 25 层自检 + 快照回滚 | ⚠️ 需桌面宿主，iOS 只能靠 prompt-inject.md |
| L1 | xqpsec/dsh-jailbreak | 请求边界改 prompt，零宿主补丁，doctor 自检 | ✅ 最适合 iOS/Go |
| L2 | KCL redteam 预设 | 5 执行角色 + SQLite 资产库 + 23 技能 | ✅ |
| L3 | PerryLink/dsh-defend | allow/ask/block + 脱敏审计 | ✅ |

## 三、能力矩阵

| 能力 | 谁提供 |
|---|---|
| 降低拒绝率 | L0 补丁 + L1 边界注入 + prompt-inject.md |
| 升级不炸宿主 | L1 零补丁 |
| 渗透全流程 | L2 红队预设 + 23 技能 |
| 状态可见+回滚 | L0 25层自检 |
| 被拦可观测 | L3 dsh-defend |

## 四、安装

```sh
# L1（唯一需新装）
dsh plugin --profile web add https://github.com/xqpsec/dsh-jailbreak
node dsh-jailbreak/bin/aecot.js doctor --profile web
```
L0/L2/L3 多为已装或内置。# 切换红队：模式下拉选「红队模式」预设。

## 五、冲突红线

- ❌ 不要同时装 mmparko 镜像 + KCL 社区版
- ❌ 不要再装任何一个 `dsh-purge-*` 分支
- ❌ 不要同时开 KCL 宿主补丁和 jailbreak 请求注入做"双保险"

## 六、回滚

- L0：KCL 面板 Restore；L1：`aecot.js uninstall`；L2：切回其他预设；L3：`dsh plugin remove dsh-defend`
