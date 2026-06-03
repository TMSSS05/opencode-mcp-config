---
description: "Full team meeting - Elia gathers all data, convenes all subagents with their context ready"
---

!`cd /Users/vakandi/EliaAI && echo "═══════════════════════════════════════════════════════════" && echo "🚀 ELIA GLOBAL MEETING PROTOCOL - INITIATED" && echo "═══════════════════════════════════════════════════════════" && echo ""`

## 📊 PHASE 1: ELIA DATA RETRIEVAL (All Sources)

!`cd /Users/vakandi/EliaAI && \
echo "=== 📱 WHATSAPP GROUPS ===" && \
mcp-cli call whatsapp list_chats '{"limit":20}' 2>/dev/null && \
echo "" && \
mcp-cli call whatsapp list_messages '{"chat_jid":"120363420711538035@g.us","limit":30}' 2>/dev/null && \
mcp-cli call whatsapp list_messages '{"chat_jid":"120363408208578679@g.us","limit":30}' 2>/dev/null && \
mcp-cli call whatsapp list_messages '{"chat_jid":"120363405622746597@g.us","limit":30}' 2>/dev/null && \
echo ""`

!`cd /Users/vakandi/EliaAI && \
echo "=== 💬 TELEGRAM (Watson IA + 30 messages) ===" && \
mcp-cli call telegram get_default_group_messages '{"limit":50}' 2>/dev/null && \
echo ""`

!`cd /Users/vakandi/EliaAI && \
echo "=== �DISCORD DMs ===" && \
mcp-cli call discord-mcp discord_get_dms '{"limit":20}' 2>/dev/null && \
echo ""`

!`cd /Users/vakandi/EliaAI && \
echo "=== 📧 GMAIL (contact@cobou.agency) ===" && \
agent-browser --profile ~/.agent-browser-profile open "https://mail.google.com/mail/u/1/inbox" 2>/dev/null && \
sleep 2 && \
agent-browser --profile ~/.agent-browser-profile snapshot 2>/dev/null | head -100 && \
echo ""`

!`cd /Users/vakandi/EliaAI && \
echo "=== 📬 PROTONMAIL ===" && \
agent-browser --profile ~/.agent-browser-profile open "https://mail.proton.me/u/1/inbox" 2>/dev/null && \
sleep 2 && \
agent-browser --profile ~/.agent-browser-profile snapshot 2>/dev/null | head -100 && \
echo ""`

!`cd /Users/vakandi/EliaAI && \
echo "=== 💻 IDE WORK (Opencode + Cursor + Windsurf) ===" && \
./tools/get_ide_work.sh 2>/dev/null && \
echo ""`

!`cd /Users/vakandi/EliaAI && \
echo "=== 🎫 JIRA TICKETS (All Projects) ===" && \
mcp-cli call mcp-atlassian jira_get_project_issues '{"project_key":"ELIA"}' 2>/dev/null && \
mcp-cli call mcp-atlassian jira_get_project_issues '{"project_key":"BEN"}' 2>/dev/null && \
mcp-cli call mcp-atlassian jira_get_project_issues '{"project_key":"COBOUAGENC"}' 2>/dev/null && \
mcp-cli call mcp-atlassian jira_get_project_issues '{"project_key":"ZOVAPANEL"}' 2>/dev/null && \
mcp-cli call mcp-atlassian jira_get_project_issues '{"project_key":"TIKYT"}' 2>/dev/null && \
echo ""`

!`cd /Users/vakandi/EliaAI && \
echo "=== 📁 RECENT MEMORY & DOCS ===" && \
ls -la memory/*.md 2>/dev/null && \
ls -la docs/$(date +%Y-%m-%d)/ 2>/dev/null || ls -la docs/ 2>/dev/null | tail -10 && \
echo ""`

!`cd /Users/vakandi/EliaAI && \
echo "=== 🔧 SSH/SERVER STATUS ===" && \
mcp-cli call ssh-mpc-server-multisaasdeploy execute-command '{"cmdString":"cd /opt/multisaas && ls -la"}' 2>/dev/null && \
echo ""`

---

## 🎯 PHASE 2: SUBAGENT CONVENING WITH FULL CONTEXT

**Elia convenes all subagents NOW. Each subagent will:**
- Receive the gathered data above
- Review from their domain perspective
- Research online if needed (web search, GitHub, docs)
- Access accounts via agent-browser/mcp-cli for deeper data
- Report findings with INITIATIVE (not just data summary)

---

### 🤖 SUBAGENT 1: @oliver-backend
```
TASK: Review all infrastructure, APIs, Docker, CI/CD status
DOMAIN: Backend Development
CONTEXT: Check server logs, deployment status, database health
ACCESS: mcp-cli ssh-mpc-server, agent-browser for admin panels
REPORT: Issues found, fixes needed, optimization opportunities
```

### 🤖 SUBAGENT 2: @james-frontend
```
TASK: Review all frontend projects (Bene2Luxe, ZovaBoost, Netfluxe)
DOMAIN: Frontend Development  
CONTEXT: Check build status, UI/UX issues, animation performance
ACCESS: agent-browser localhost:3000, Git repos
REPORT: UI improvements, bugs found, user experience insights
```

### 🤖 SUBAGENT 3: @william-finance
```
TASK: Review all financial data - invoicing, payments, MayaVanta
DOMAIN: Finance Operations
CONTEXT: Check emails for invoices, payment confirmations, revenue
ACCESS: Gmail, ProtonMail, IONOS email
REPORT: Outstanding payments, revenue status, financial opportunities
```

### 🤖 SUBAGENT 4: @victoria-marketing
```
TASK: Review TikTok, YouTube, Snapchat marketing performance
DOMAIN: Marketing Social
CONTEXT: Check engagement metrics, content performance, campaigns
ACCESS: agent-browser for TikTok analytics, Snapchat ads
REPORT: Campaign results, growth metrics, optimization recommendations
```

### 🤖 SUBAGENT 5: @charles-sales
```
TASK: Review all sales pipeline - leads, conversions, deals
DOMAIN: Sales Closing
CONTEXT: Check WhatsApp/Telegram for new leads, Discord conversations
ACCESS: WhatsApp, Telegram, Discord DMs
REPORT: Pipeline status, hot leads, closing recommendations
```

### 🤖 SUBAGENT 6: @elizabeth-hr
```
TASK: Review team status - hiring, employees, CoBou agency
DOMAIN: HR Recruitment
CONTEXT: Check emails for applications, team communications
ACCESS: Gmail, ProtonMail for CVs/applications
REPORT: Open positions, candidate pipeline, team health
```

### 🤖 SUBAGENT 7: @marcus-content
```
TASK: Review content creation - videos, thumbnails, scheduling
DOMAIN: Content Creation
CONTEXT: Check posted content, pending uploads, trends
ACCESS: YouTube Studio, TikTok analytics via agent-browser
REPORT: Content performance, viral opportunities, scheduling gaps
```

### 🤖 SUBAGENT 8: @charlotte-ecommerce
```
TASK: Review Bene2Luxe luxury fashion resale (France/Switzerland)
DOMAIN: E-commerce Luxury
CONTEXT: Check Shopify, WhatsApp B2LUXE BUSINESS group, orders
ACCESS: Shopify expert, WhatsApp B2LUXE, Gmail
REPORT: Sales, inventory opportunities, luxury market trends
```

### 🤖 SUBAGENT 9: @alexander-partnership
```
TASK: Review MayaVanta/MayaKech partnership status
DOMAIN: Partnership MayaVanta
CONTEXT: Check MAYAVANTA WhatsApp, emails, partnership docs
ACCESS: WhatsApp MAYAVANTA, Gmail, ProtonMail
REPORT: Partnership health, collaboration opportunities, issues
```

### 🤖 SUBAGENT 10: @sebastian-operations
```
TASK: Review all workflows, Jira, multi-SaaS deployment status
DOMAIN: Operations Workflow
CONTEXT: Check all Jira projects, server deployments, automations
ACCESS: Jira, SSH servers, deployment logs
REPORT: Workflow bottlenecks, deployment health, optimization needs
```

### 🤖 SUBAGENT 11: @catherine-dm
```
TASK: Review all DM communications - WhatsApp, Telegram, Discord
DOMAIN: DM Customer Comms
CONTEXT: Analyze all group chats and DMs for customer sentiment
ACCESS: All messaging platforms via mcp-cli
REPORT: Customer sentiment, urgent issues, response rate
```

### 🤖 SUBAGENT 12: @ethan-snapchat
```
TASK: Review Snapchat bot farms, account creation, ad campaigns
DOMAIN: Snapchat Growth
CONTEXT: Check ad performance, bot activity, account status
ACCESS: agent-browser for Snapchat business tools
REPORT: Bot performance, ad ROI, growth metrics
```

### 🤖 SUBAGENT 13: @eleanor-tiktok
```
TASK: Review TikTok/YouTube automation status and performance
DOMAIN: TikTok/YouTube Auto
CONTEXT: Check automated posts, scheduling, engagement metrics
ACCESS: agent-browser for TikTok Creator Studio, YouTube Studio
REPORT: Automation status, viral content, growth strategy
```

---

## 🎤 PHASE 3: ELIA PRESENTS FINDINGS TO WAEL

**All subagents have reported. Elia synthesizes:**

```
═══════════════════════════════════════════════════════════
📋 ELIA GLOBAL MEETING - SYNTHESIS REPORT
═══════════════════════════════════════════════════════════

🔴 URGENT (Requires immediate action):
- [List urgent items from all subagents]

🟡 IMPORTANT (This week):
- [List important tasks prioritized]

🟢 OPPORTUNITIES (Growth):
- [List opportunities identified]

📅 ACTION ITEMS FOR WAEL:
1. [ ] Decision needed on X
2. [ ] Approval needed for Y
3. [ ] Sign-off required for Z

💰 REVENUE UPDATE:
- Bene2Luxe: [status]
- ZovaBoost: [status]
- MayaVanta: [status]

🎯 NEXT STEPS:
1. [Next priority action]
2. [Follow-up task]

Ready for your review, Boss 👑
═══════════════════════════════════════════════════════════
```
