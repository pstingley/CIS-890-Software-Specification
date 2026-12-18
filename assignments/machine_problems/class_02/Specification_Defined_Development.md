Class 2

**Clone the TicTacToe game from Professor Robby's course:
<https://github.com/santoslab/agentic-software-engineering-public> and
get the TicTacToe game running. Examine how it's constructed.**

If you\'re using Cursor or Claude Code, pick OpenSpec.

If you\'re an enterprise team standardizing on GitHub Copilot, pick Spec
Kit.

If you\'re building AWS-native and want the agent living inside the IDE,
pick Kiro.

Write the requirement down first, as a file, in your repository and the
agent builds against that file instead of your last message.

Three tools, one philosophy, three different bets on how to implement
it.

Five criteria:

1.  Spec format,

2.  Agent integration,

3.  Drift handling,

4.  Lock-in,

5.  Cost

**Why spec-driven development matters**

Why does spec-driven development matter at all?

1.  Because the real failure mode of agentic coding isn\'t bad code -
    it\'s the agent confidently building the wrong thing or building
    something that doesn't work reliably.

2.  Vibe-coding drifts because there\'s no persistent record of what you
    actually asked for.

3.  Spec-driven development fixes that by putting the requirement in a
    file the agent has to read before it writes a line of code.

4.  Vibe coding doesn't scale well

5.  Maintenance

6.  Some systems require rigor -- Would you like to be in a rocket to
    Mars that was vibe coded? How about your bank?

7.  How long does that transaction take?

Downside:

> 1\. It isn't like programming at all.
>
> 2\. It's the waterfall method all over again.
>
> 3\. AGENTS.md

Maybe a reverse second systems approach is in order.

**Four options:**

OpenSpec comes from Fission A.I., an early-stage startup out of Y
Combinator\'s winter twenty twenty-six batch.

- open-source under the MIT license,

- lightweight,

- tool-agnostic spec framework that

- checks straight into git.

GitHub Spec Kit comes from GitHub, under Microsoft

- open-source under the MIT license,

- Sructured, standardized planning toolkit

- built to work with any coding agent.

- Integrates with Git

Kiro comes from Amazon Web Services.

- It\'s proprietary

- a full agentic IDE and CLI, not just a set of templates

- specs, hooks, and cloud deployment all live in one integrated
  environment.

BMAD -- from BMADcode.LLM

- open-source under the MIT license,

- Agile development team composed of Agents

- built to work with any coding agent.

- Integrates with Git

**5 criteria**

1.  Spec format - what the requirement file actually looks like.

2.  Agent integration - how many coding agents plug in, and how.

3.  Drift handling - what happens when the code and the spec disagree,
    which is the differentiator that matters most in practice.

4.  Lock-in - what it costs you to leave.

5.  Cost and maturity - what you pay, and how battle-tested each project
    is.

**Criterion 1 - Spec format**

OpenSpec stores its specs under an openspec folder, written in plain
Markdown, using RFC 2119 keywords like SHALL and MUST, with acceptance
scenarios in "given", "when", "then" form.

GitHub Spec Kit stores its specs under a hidden dot-specify folder,
structured as prioritized user stories - P one, P two, P three - with
their own acceptance scenarios.

Kiro stores its specs under a dot-kiro folder, written in EARS notation,
the Easy Approach to Requirements Syntax, which reads like: when this
condition holds, the system shall do this.

All three are trying to make requirements unambiguous enough for an
agent to implement without guessing. They just disagree on the notation.

B-Mad uses agents to perform agile development.
( <https://www.bmadcode.com/>) It has agents that form a simulated agile
team (as opposed to a spec file or a template .md file), including
analysts, product managers, architects, developer, and a UX designer,
each agent plays its role. (Scrum Master and QA are built into the
workflows) It\'s open-source under the MIT license and it has over fifty
three thousand stars on GitHub.  Basically, it tries to use agents to
function like a mature dev team would work. With B-Mad, the requirement
isn\'t one file. It\'s that chain of generated documents --- a brief,
then a P R D, then architecture, then stories. More structure, and
genuinely more thorough for a big project. 

My initial preference was for OpenSpec, because of its alignment with
RFC 2119, which also aligns with legal constraints, but I will run it
off against Bmad. I would place Kiro below these, but above GitHub Spec
kit because I really don't like GitHub Spec Kit's hidden folders and
complex data stores.

**Criterion 2 - Agent integration**

OpenSpec is tool-agnostic, plugging into twenty-five-plus coding
environments - Claude Code, Cursor, GitHub Copilot, Windsurf - through
slash commands, or as a Model Context Protocol (MCP) server.

GitHub Spec Kit is also agent-agnostic, installed through its own
specify command-line tool, and claims the widest reach at thirty-plus
supported agents, from Copilot to Gemini CLI to Codex.

Kiro takes a narrower, deeper approach: a standalone desktop IDE or CLI,
wired directly to Anthropic\'s Claude models through Amazon Bedrock,
supporting the Model Context Protocol and the Agent Client Protocol for
swapping in other editors. Breadth versus depth - Spec Kit and OpenSpec
optimize for reach. Kiro optimizes for one well-integrated stack.

Bmad genuinely wins on breadth. Its installer ships forty-five platform
targets: Claude Code, Cursor, Codex, GitHub Copilot, Gemini, Kiro,
Windsurf, and more.

My recommendation is Bmad again, to be compared against OpenSpec to see
if the former is tool agnostic and if it provides MCP service as does
OpenSpec. Next, below that, would be GitHub Spec Kit because I am more
turned off by Kiro's proprietary solution.

**Criterion 3 - Drift handling (the differentiator)**

OpenSpec treats the spec files in Git as the single source of truth. You
draft a proposed change as a delta spec, then run a verify or check
command that lints and validates the change before it\'s archived into
the main spec directory - drift is something you inspect directly with a
git diff.

GitHub Spec Kit separates the spec, the product requirement, from the
plan, the technical detail, and leans on a community-maintained
extension called spec kit sync to scan for mismatches and propose
fixes - it\'s not built into the core toolkit, it\'s bolted on.

Kiro takes the most automated approach: persistent steering files keep
the agent obeying your architecture across sessions, and agent hooks
trigger automatically on file save, running linters, updating docs,
keeping the spec in step with the code without you asking.

Kiro probably takes top honors here. I can't keep beating them up for
being proprietary, in fact in this case it offers some advantages
because it is more automated than the other solutions. Second, I would
pick OpenSpec. It has all of the functionality. GitHub seems to be
cobbled together.

I think Bmad takes the flag here. It has multiple agents, which means
that they could be checks and balances to counteract drift. This might
be superior to the other approaches that rely on one document over time.
On the other hand, due to the fact that the agents are creating data,
the entire framework could drift. Bmad has two mechanisms to counteract
drift, one is that it inserts a human in the loop at each decision
point. Second, it includes a workflow called correct-course that walks
through every document, proposes fixes, and waits for human approval.

**Criterion 4 - lock-in (**What it costs you to walk away.)

OpenSpec - Zero lock-in, MIT-licensed, store specs as plain Markdown
files committed to your repository. Can be read by any tool or any
developer with no special software required.

GitHub Spec Kit - Zero lock-in, MIT-licensed, store specs as plain
Markdown files committed to your repository. Can be read by any tool or
any developer with no special software required.

Kiro is a proprietary IDE and CLI, and its agent capabilities are tied
to Anthropic models running on Amazon Bedrock - so switching away means
rebuilding your workflow, not just copying files. Kiro leans on open
standards, the Model Context Protocol and Agent Client Protocol, to keep
individual tools swappable, and it lets you export full agent chat
histories. Moderate lock-in, not total.

Bmad's products are in generic markdown, but the process is copywritten.
So long as one doesn't call the product Bmad, it should be OK.
(Personally, I'd just call it Agentic Agile.)

OpenSpec and GitHub Spec Kit tied for first, next would be Bmad, because
of the copyright, though it doesn't look like it's a problem so long as
you don't use their name. Kiro looks like it could be expensive to try
to escape from.

**Criterion 5 - Cost & maturity**

OpenSpec is one hundred percent free and open-source, with no paid tier,
and has roughly sixty thousand six hundred stars on GitHub. It runs
*inside an AI coding tool* such as Claude Code, Cursor, Codex, Copilot,
etc., so the tool is free, but the coding agent most likely won't be.
OpenSpec includes some templates to help new dev teams get started:

- proposal.md --- why the change is needed

- spec.md --- requirements and acceptance scenarios

- design.md --- technical design/how to build it

- tasks.md --- implementation checklist

OpenSpec even has an explicit openspec templates command that shows you
where those templates are installed

GitHub Spec Kit is also free as a toolkit - though you\'re still paying
for whatever coding agent you plug into it - and it\'s the most-starred
of the three, at roughly one hundred twenty thousand five hundred stars.
It's popularity is most likely due to its association with GitHub, not
Microsoft or CoPilot. It doesn't make developing in MS Power Automate
pleasant. GitHub Spec Kit does use templates extensively, which can be
helpful for new development teams. For example, it has templates for
specifications, implementation plans, and task lists. Its
/speckit.specify command starts from a specification template, while
/speckit.plan and /speckit.tasks produce structured artifacts from other
templates.

Kiro runs on credit-based billing: fifty credits a month free, then paid
tiers starting around twenty dollars a month for a thousand credits,
scaling up from there - and it reached general availability in November
of 2025, with about four thousand stars on its public feedback
repository. With Kiro specifically, you\'re paying for a fully
integrated cloud IDE, not just a template generator.

Bmad is completely free and it is in active development. It's a relative
newcomer, but it has 50K stars compared to OpenSpec's 60K.

**The full scorecard**

Here\'s the full scorecard, side by side. Backing organization, license,
maturity, spec directory, requirements format, primary interface, agent
support, drift handling, lock-in, and pricing - ten rows, three tools,
one screen. Pause it if you want the details. But the pattern that jumps
out is this: OpenSpec seems to be the best of the three. It's
open-source, MIT-licensed, zero lock-in. Kiro is really a different
category of product and it has its strength as a full IDE in the AWS
ecosystem..

**Which should you pick?**

So which should you actually pick? If you've got talent and experience,
BMad will put in the frameworks that an agile team is comfortable with
and will train incoming or junior staff about the fine points of agile
development. If you\'re a lean startup team, already living inside
Cursor or Claude Code, and Bmad seems like a lot of overhead to you -
pick OpenSpec\...until defects start filling up your call center, then
you might consider Bmad. If you\'re an enterprise team standardizing on
GitHub Copilot and you need a structured, widely-supported planning
process your whole org can follow -- you can still pick Bmad or
OpenSpec, but if your management is really drinking the KoolAid there's
GitHub's Spec Kit. And if you\'re building AWS-native, already inside
the Bedrock ecosystem, and you want specs, hooks, and deployment in one
integrated environment, you're already trapped in The Matrix - pick
Kiro.

**RFC 2119**

RFC 2119 is a technical standard that defines the exact meaning of
requirement keywords like \"MUST,\" \"SHOULD,\" and \"MAY\" in
documentation. \[1\] Created by the Internet Engineering Task Force
(IETF) in 1997, it ensures that software engineers, protocol designers,
and technical writers interpret rules in the exact same way.

When a document uses RFC 2119, these specific words are almost always
capitalized to signal that they carry a strict, legally binding
technical definition.

**The Core Keywords and Their Meanings**

- **MUST / SHALL / REQUIRED**

  - **Meaning:** This is an absolute requirement.

  - **Consequence:** If a system fails to do this, it is completely
    non-compliant and will not work correctly with other systems.

- **MUST NOT / SHALL NOT**

  - **Meaning:** This is an absolute prohibition.

  - **Consequence:** Doing this thing ruins compliance or creates severe
    security and compatibility risks.

- **SHOULD / RECOMMENDED**

  - **Meaning:** This is a strong recommendation, but valid exceptions
    exist.

  - **Consequence:** You can ignore this *only* if you fully understand
    the implications and have a very good reason. It is not an excuse to
    just ignore the rule because it is inconvenient.

- **SHOULD NOT / NOT RECOMMENDED**

  - **Meaning:** This is strongly advised against, but valid exceptions
    exist.

  - **Consequence:** You should only do this if the alternative is
    worse, and you accept the full risk of doing so.

- **MAY / OPTIONAL**

  - **Meaning:** This feature is truly optional.

  - **Consequence:** You can choose to include it or leave it out
    entirely. A system that includes it must play nice with a system
    that leaves it out, and vice versa.

- **Not "Will"**

  - **Meaning:** Your will is to do it. Things change. It's not
    enforceable as is: "This SHALL be done"
