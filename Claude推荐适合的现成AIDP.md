请全网深度搜索现成软件、应用、工具、程序或项目，寻找最快落地出结果（我的目标是实现 AI 与终端工具的自动化交互，解放双手，避免在 AI 对话和 Termux 之间反复复制粘贴命令及结果。

具体场景如下：
1. 设备环境：
   - 安卓手机：红米 Note 12 Turbo，运行 MIUI 14 系统，基于安卓 13 内核。
   - VR 设备：Quest 2，运行 V2.10 系统。
2. 当前工作流：
   - 让 AI 针对上述设备生成排查方案、故障诊断或执行指令。
   - 手动将 AI 生成的命令粘贴到安卓设备的 Termux 应用中执行。
   - 将 Termux 的执行结果复制并粘贴回 AI 对话输入框。
   - 循环往复上述过程。
3. 期望目标：
   - 建立自动化流程，让 AI 和相关工具直接交互运行。
   - 消除手动复制粘贴命令和结果的环节，实现“解放双手”。所以把我的手抽出来，这是啊最核心的目的和结果）的方案：让 AI 自主分析 Android/Quest 2 设备故障、动态生成诊断命令、自动执行、自动回传结果，并根据结果持续决策和执行，直至完成诊断（形成排查、分析、执行或诊断闭环）。彻底消除人工复制粘贴和逐步干预。可使用手机、电脑或云端，不限技术路线，免费付费均可考虑（不是说付费可以考虑，而是说即使付费，也要明确某个项目需要付费。你要提这个项目，但要说明它的免费方面、付费方面以及成本方面。）。请按实际部署速度及完整闭环实现时间排序，核实真实功能、设备兼容性、人工介入程度、部署步骤、成本信息，给出最快可执行方案。
（另外一个我要补充的补充说明就是要注意你使用的 token，因为你是限量的，咱们还是采用能节省 token 就节省 token 的方式。比如你回复的字数、内容长度等所消耗的 token，我们能省则省，没必要的话不用说。

目的是让我把手抽出来，请寻找并评估能够最有效地实现这一结果的项目。比如说你可能列出来几个，然后不用解释太多，每个注释很多、解释很多，它怎么这个怎么怎么样、那个怎么怎么样。你先说出来，如果我有详细的我需要问你，我会问你。包括以后也是这个原则，就是节省 token 原则。把这个节省Token相关原则做到永久记忆里。先不用展开说，需要问你我会问你。有的你需要说的简明扼要，先点到先点出来。我主要要的是结果，就是你真的能够帮我全网深度检索搜索，然后到底什么项目适合我的需求、达到我的目的。）

正在把你的节省 token 原则存入记忆，同时并行检索现成项目。

聊天窗口里的 AI 碰不到你的 Termux。要免复制粘贴，只能让带工具循环的 agent 直接跑在手机或电脑上，自己执行命令、读结果、再决策。按落地速度排序：

speed-arch/agent（Termux 内 Python agent），约 5 分钟。模型能自己调用 shell、读写文件，普通命令可一键全放行，只有改/删类命令仍会询问，默认接火山方舟的国内接口。同类还有 zxxzxx1314/Z-agent-termux，带 /auto 全自动模式，需自备 DeepSeek key 并充值。项目免费，模型 API 按量付费。两个都是小众项目，稳定性未核实。
GitHub - speed-arch/agent: Termux AI Agent · GitHub
 +2
Zafiro（niki914/zafiro，安卓 APK agent），约 10 分钟，不用敲命令。MIT 开源免费，自带 shell/Python，支持 Shizuku（无需 root），可连接 Termux，README 列了 DeepSeek、Kimi、百炼、硅基流动等接入，需 Android 11+。仅模型 API 付费。它和 Termux 的联动实际效果未验证。
github
Claude Code + DeepSeek 端点，agent 循环最强，约 15–30 分钟。Termux 没有官方版，要用社区安装器，如 Ryovx/Termux-Claude-Code、ferrumclaudepilgrim/claude-code-android。DeepSeek 官方提供 Anthropic 兼容的 base_url，可直接接 Claude Code，不需要 Anthropic 账号。CLI 免费，DeepSeek API 按量付费。风险是依赖社区补丁，下载 Anthropic 二进制在大陆可能需要代理。
api-docs.deepseek.com
opencode（HanSoBored/opencode-termux），约 20 分钟。官方 npm 安装在 Termux 上会失败，要用补丁版。有 DeepSeek free 模型的配置示例，大陆可用性未核实。
github
RikkaHub + termuxgpt/termux-mcp，保留聊天界面。termux-native-mcp 是原生 MCP 服务，RikkaHub 等客户端可连。免费开源，模型 API 另付；能否多步自主循环取决于客户端，未核实。claude.ai 自定义连接器不推荐，它是否可用取决于订阅计划，你是免费版。
github
github
电脑路线（一台电脑管两个设备，最稳，前提是有电脑）。电脑上跑 Claude Code 或 opencode，配 ADB 类 MCP：android-pilot（claude mcp add android -- uvx android-pilot）或 adb-tui（120+ 个工具）。Quest 用 Meta 官方的 npx -y @meta-quest/hzdb mcp server。全免费，只有模型 API 付费。
GitHub - minhalvp/android-mcp-server: An MCP server that provides control over Android devices via adb · GitHub
 +2

两个前置条件

手机：Termux 自身权限有限，要查系统级故障得让它自连 adb（pkg install android-tools，再 adb pair / adb connect 127.0.0.1）。同机自连后，adb shell 以 shell 身份运行，权限高于 Termux，但重启后要重新连接。
raw.githubusercontent.com
Quest 2：先开开发者模式，首次需 USB 线执行 adb tcpip 5555，之后可无线连接。之后 agent 在手机 Termux 里 adb connect <Quest IP>:5555 即可控制头显。重启后可能要重做，未核实。
gist.github.com

所有 API 价格我都没逐项核实。

建议：先装 #1 或 #2，再配 adb 自连，10 分钟内能跑通闭环；不够强再升级 #3。全自动等于给 AI 完整 shell，先只放行只读诊断命令。要哪个的详细步骤，直接报名字。

Sources: speed-arch/agent · Z-agent-termux · Zafiro · DeepSeek Anthropic API · Termux-Claude-Code · claude-code-android · opencode-termux · termuxgpt/termux-mcp · android-pilot · adb-tui · Meta hzdb · ADB 自连 · Quest 无线 adb

关于 Speed Arch/Agent 默认接火山方舟国内接口的问题：

它能接别的 AI API 吗？比如 ChatGPT 或 Gemini 的 API？
下面那两个同类项（第一点中提到的另外两个）是否也支持接 ChatGPT 或 Gemini 的 API？。。。。。。。同样的问题也给到第二大点，就是 ZAFIRO另外，你提到的 ZXXZXSE314 和后面的 Z Agent Termux，是一个还是两个？我没太明白。刚才我说的两个，你明白我意思就好。。。。。。。那你说的第 3 点 Claude Code 它收费吗？然后你怎么总说 DeepSeek 呢？

我不希望用，我目前只考虑免费 API，比如 Gemini 的；还有收费的，我目前只考虑 ChatGPT 的 API。如果有其他非常好或者价格便宜的，我或许也可以考虑。但是至少得比 ChatGPT 的性价比高，比如说 ChatGPT Luna或者 GPT Luna Flex。。。。你提到的很多点都存在一个问题：你老说 DeepSeek，我不明白这是什么意思，为什么老提 DeepSeek？

不是有很多 API 吗？比如境外的 ChatGPT、Gemini 等，包括很多免费 API 和部分收费 API。

另外，你所说的这些，是否都能使用我提到的 ChatGPT API、Gemini API 等 API？。。。。。。就是看你有的那里面写的斜杠，比如说 Termux GPT / Termux MCP，那是或者的意思吗？那个斜杠。然后第 5 点，Rika Hub 那个方案你没有说多长时间能够部署完毕。。。。。Open Code 是不是 OpenAI 的 Code 呀？那收费吗？。。。。。

一、你的问题

speed-arch/agent：能接。火山方舟只是默认值，改 AI_BASE_URL、AI_MODEL、AI_API_KEY 三个环境变量就行，它的 README 示例就改成了 DeepSeek 的 /v1 地址。ChatGPT 填 https://api.openai.com/v1，Gemini 填 Google 的 OpenAI 兼容地址。这两个我都没实测。
Z-agent-termux：能接。./switch_api.sh 选"2.自定义"，填地址、模型名、Key，README 明说可换 Claude/GPT 等。Gemini 同样走兼容地址，未实测。
一个还是两个：zxxzxx1314/Z-agent-termux 是一个项目，zxxzxx1314 是作者名，Z-agent-termux 是项目名，斜杠是"作者/项目"，不是"或"。termuxgpt/termux-mcp 也是这个格式。所以第一类里共两个项目：speed-arch/agent 和 Z-agent-termux。
Zafiro：支持 OpenAI 和 Gemini。它的 README 还列了 Anthropic、DeepSeek、OpenRouter、Kimi、百炼、硅基流动。
Claude Code 收费吗：需要 Claude 订阅或 Console API 账号，免费版 Claude 不含 Claude Code。它也不能直接接 OpenAI/Gemini，要多加一层转换代理，如 1rgs/claude-code-proxy，Termux 上更折腾。按你的偏好，这个方案降级，不推荐。
GitHub - ferrumclaudepilgrim/claude-code-android: Run Claude Code natively on Android via Termux or AVF (Android Virtualization Framework) -- no desktop, no SSH, no root required. · GitHub
 +2
为什么总提 DeepSeek：因为它是我找到的唯一同时满足三条的选项：官方提供 Anthropic 兼容端点、大陆直连、便宜。所以才用来配 Claude Code。你只考虑 Gemini 和 OpenAI，后面我不再提它。
RikkaHub 方案约 10–15 分钟：装 APK 并填 key（约 5 分钟），Termux 里 pkg install termux-mcp 并启动 termux-native-mcp（约 5 分钟），在 RikkaHub 里添加 MCP 指向 127.0.0.1:8081（约 3 分钟）。RikkaHub 支持自定义 OpenAI/Google/Anthropic 兼容 API，并支持 MCP，termux-native-mcp 就是为 RikkaHub 这类 MCP 客户端准备的。能否自动多步循环未核实。
github
github
opencode：不是 OpenAI 的，是 SST/Anomaly 团队的开源编码 agent，OpenAI 自己的叫 Codex CLI。opencode 免费，支持 75+ 家模型提供商，包括 OpenAI 和 Gemini，用你自己的 key 付模型费。官方另有可选的低价订阅 OpenCode Go，不是必需。
opencode
opencode

二、你的 API 偏好

Gemini 免费：AI Studio 的 API 有免费层，仅限部分模型，且免费层内容会被用于改进产品。agent 一次任务调用很多次，容易触顶限速，具体额度以你 AI Studio 面板为准。
ai.google.dev
OpenAI 付费：GPT-6 Luna 标准档是每百万输入 $0.10、输出 $0.50，已经很便宜，粗估一次诊断会话只要几美分。Flex 半价但排队慢，OpenAI 页面还说 Flex 测试在收尾，别依赖它，用标准档即可。
eesel
developers.openai.com
网络：如果你在大陆，OpenAI 和 Gemini 的 API 直连通常不通，要让 Termux 的流量走你的代理。

三、按你的偏好重排

Zafiro：两家原生支持，装 APK 即用，约 10 分钟。
RikkaHub + termux-mcp：保留聊天界面，约 10–15 分钟。
opencode：Termux 需补丁，约 20 分钟。
Codex CLI 的 Termux 版 @aryanxispe/codex-termux：npm 一行安装，codex login 登录。OpenAI 官方 CLI 的个人移植版，只支持 OpenAI。
github
speed-arch/agent、Z-agent-termux：理论可接，但都是几乎没人用的小项目（0–1 星），放最后。
Claude Code：不推荐，原因见上。

建议：先装 Zafiro，用 Gemini 免费 key 跑通，再换成 Luna 的 key。

Sources: Zafiro · RikkaHub · opencode providers · Gemini API pricing · GPT-6 Luna pricing · codex-termux · claude-code-proxy · speed-arch/agent · Z-agent-termux

这里面有个问题，就是说我问你能接不能接，你就说能接就行了。能接就是能接，不能接就是不能接。你不用说那些解释具体怎么接，我还没有到问那一步呢。你这样不够节省 Token

啊，收到这个请回复数字 1。

1

你说 DeepSeek 便宜，它能比 GPT-6 Luna Flex 的 API 价格便宜吗？一句话回答我。

不能。DeepSeek V4.1 Flash 官方价约为每百万输入 $0.30、输出 $1.20（非峰时减半，约 $0.15/$0.60），而 GPT-6 Luna 的 Flex 档是 $0.05/$0.25，所以我之前说它便宜是过时信息。
deepseek v4 1 flash
 +2

你刚刚前面给我的第3点，按你的偏好重排：

ZAFIRO
Rika Hub 加 Termux-MCP
...
Claude Code（不推荐，原因见上）

然后这个排序是你根据我的需求，截止到目前的推荐顺序是吧？如果是的话，你推荐这个顺序的考量因素是怎样的？也就是基于什么样的考量，才给出这样的推荐顺序呢？

是，这是截至目前按你的需求给的推荐顺序。考量因素按重要性排：

支持你要的 API：Gemini 免费、OpenAI 付费，两家都能接才靠前。Zafiro、RikkaHub、opencode 的文档或 README 明确支持两家；speed-arch/agent 和 Z-agent-termux 只是理论能接，没实测；Codex 版只支持 OpenAI。
落地速度：装 APK 比敲命令快，所以 Zafiro 排第一，RikkaHub 要装两个组件，opencode 在 Termux 要打补丁。这些耗时是我的估算，不是实测。
成熟度：Zafiro 有 299 星且持续更新，RikkaHub 有 6.1k 星，最稳。speed-arch/agent 和 Z-agent-termux 只有 0–1 星，放后面。
github
闭环能力和额外麻烦：能自己执行命令、读回结果、继续决策才算闭环。Claude Code 要多加一层转换代理，所以垫底。

这些我都没实测，Zafiro 和 Termux 的联动也只是看文档。如果你更看重成熟度而不是速度，RikkaHub 可以排第一。

我想问的是，要达到我的目的，是不是必须使用 AI 的 API？

如果是这样的话，我们先不考虑 API 的具体选择，但请你看看是否需要重新排序。如果需要重新排序，请告诉我它支持哪些 API。不是把 Gemini 和 OpenAI 放在前面。我们要的结果是能够解放双手，避免复制粘贴。

关于支持 API 的事情，放到解释或说明中。抛开对 API 的支持数量或具体支持的 API 来讲，看看要不要重新排序。

当然它得支持 AI，但把“支持什么 AI”放到说明里，而不是作为排序的依据或考量因素。支持的多也好、少也好，支持这个不支持那个，都不是排序的要素，只是说明的备注。尽量节省字数，节省 token地回答

是。没有模型就没有 AI 自己决策，要么填 API key，要么用订阅账号登录（Codex、Claude Code 支持）。

要重排。依据：闭环自主度 > 落地速度 > 成熟度，API 支持只作备注。

Zafiro：APK 安装，约 10 分钟，权限规则可配置，能否完全免确认未核实。备注：OpenAI、Gemini、Anthropic、DeepSeek、OpenRouter、Kimi、百炼、硅基流动。
Codex CLI Termux 版：npm 一行安装，agent 循环成熟，但是个人移植版（1 星）。备注：用 codex login 登录，仅 OpenAI。
github
opencode：循环成熟，Termux 需补丁，约 20 分钟。备注：支持 75+ 家模型提供商，含 OpenAI、Gemini。
opencode
Claude Code：循环成熟，但 依赖社区补丁来适配 Termux，约 15–30 分钟。备注：原生 Anthropic（订阅或 API key），接别家要加转换代理。
github
RikkaHub + termux-mcp：保留聊天界面，自动多步循环未核实。备注：支持 OpenAI、Google、Anthropic 兼容 API，并支持 MCP。
github
speed-arch/agent：约 5 分钟最快，但改、删类命令始终要确认，不能完全免手。备注：任意 OpenAI 兼容地址（未实测）。
Z-agent-termux：有 /auto 全自动，但作者自己警告会陷入死循环、狂刷 API 烧钱。备注：同上。

变化：Claude Code 从末位升到第 4，RikkaHub 从第 2 降到第 5，speed-arch 和 Z-agent 仍靠后。自主度和速度都是按文档推断，未实测。

一句话解释你这里所说的“闭环自主度”这个词。

闭环自主度，就是 AI 能在不要你动手的情况下，自己执行命令、读取结果、决定下一步，一路做到诊断完成的程度，需要你逐条点确认、容易卡住或陷入死循环的，自主度就低。

你所说的“能否完全免确认”未核实，这个“完全免确认”指的就是说不需要我手动确认，它能够自动流畅地执行，是吗？一句话回答我

是，指它执行命令时不用你点确认，自己一路直接跑完。

我感觉就是说这个有这个闭环自主度和落地速度就可以了 这个成熟度是啥呀 100字以内解释一下

成熟度指项目稳不稳、有没有人维护、坑多不多，我主要看 GitHub 星数和更新活跃度。它影响实际落地：安装快但一跑就崩的小项目，最后反而更费时间。你若只看自主度和速度也行，但成熟度可作同分时的参考。

把成熟度也列为参考和备注信息吧 然后就是看那个前面两项 也就是闭环自主度和落地速度 你看看 如果只保留这两项 然后其他的 包括之前所说的支持什么API以及成熟度 都作为这两项信息 都作为备注信息的话 或者说补充说明信息的话 那么只保留前两项 那么需不需要重排

要，小调整如下，括号里是备注（支持的 API / 成熟度）：

Codex CLI Termux 版：自主度高，npm 一行安装，最快。（仅 OpenAI；个人移植版，1 星）
Zafiro：自主度中高，权限规则可配置，能否完全免确认未核实，约 10 分钟。（OpenAI、Gemini 等多家；299 星）
opencode：自主度高，约 20 分钟。（75+ 家含 OpenAI、Gemini；较成熟）
Claude Code：自主度高，15–30 分钟。（原生 Anthropic，接别家要加转换代理；成熟）
Z-agent-termux：有 /auto 全自动，但可能陷入死循环，约 5–10 分钟。（任意 OpenAI 兼容地址；1 星）
speed-arch/agent：约 5 分钟，但改、删类命令仍要确认。（同上；0 星）
RikkaHub + termux-mcp：能否自动多步循环未核实，10–15 分钟。（OpenAI/Google/Anthropic 兼容；6.1k 星）

变动：Codex 升到第 1，RikkaHub 降到末位，Z-agent 排到 speed-arch 前面。自主度都是按文档推断，Codex、opencode、Claude Code 的免确认模式是凭印象说的，未核实。

