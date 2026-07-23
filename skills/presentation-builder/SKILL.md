# Presentation Builder

Trigger: "create session", "create slides", "presentation for", "lunch and learn", "build a deck", "session content"

## Process

1. Clarify scope: topic, audience, duration, session number (if series), delivery format (Teams/in-person)
2. Check systems coverage: read relevant config and skills to ensure content reflects what's actually configured, not assumed
3. Structure the content:
   - If part of a series: open with recap of previous sessions (30 sec each)
   - Define slide sequence: one assertion heading per slide, topics grouped sequentially (never bounce between topics)
   - Define demos: focused on what the audience does daily (PRs, CI, tickets, not niche ops tasks unless audience is ops)
   - Define timing: 1 min per slide, 3-4 min per demo, remaining time as live terminal + Q&A
4. Validate timing: total (slides + demos + Q&A + close) must fit the duration. If over, cut Q&A or combine slides. If under, add prepared demo options for live section.
5. Quality checklist - every slide deck must be:
   - Concise: one idea per slide, no text walls
   - Cohesive: consistent theme, terminology, and narrative throughout
   - Compounding: each slide builds on the previous, no standalone islands
   - Incremental: small conceptual steps, not big jumps
   - Sequential: topics grouped, never bouncing between subjects
6. Generate three deliverables in order:
   a. Script (markdown): timing cues, [Show slide N] markers, [Switch to terminal] markers, SAY blocks with exact words, demo commands, fallbacks table, delivery notes
   b. Slides (PPTX via python-pptx): dark theme (#0f1419 bg, #1d9bf0 blue, #ffffff white, #71767b grey), assertion headings, max 6 elements, enriched speaker notes with full talking points + demo commands + timing
   c. Handout (markdown): standalone reference with tables, templates, key takeaways, homework
7. Verify alignment: confirm every slide is referenced in script, demo numbering is sequential (no gaps), topics don't bounce, timing adds up

## Slide Design Rules

- Background: #0f1419 (dark), cards: #16181c with #2f3336 border
- Headings are assertions not labels: "A skill takes 30 seconds to build" not "Build Your Own"
- Max 6 visual elements per slide (cognitive load research, David JP Phillips)
- 1 minute per slide maximum
- Distracted person test: heading alone conveys the takeaway
- No full sentences in slide body, short fragments as guideposts
- Font: 36pt heading, 16pt subtitle, 12-14pt body
- Footer: series tracker showing all sessions with current highlighted
- Widescreen: 13.333 x 7.5 inches

## Speaker Notes Rules

- Include full SAY text (exact words to speak)
- Include timing markers [MM:SS-MM:SS]
- Include [Switch to terminal] and demo commands ready to copy
- Include what to drop in chat and when
- Include fallback if demo fails
- Self-contained: presenter should not need the script file open

## Demo Selection Rules

- Ask: "what does the AUDIENCE do daily?" not "what's impressive?"
- Engineers: PRs, CI runs, code review, tickets, deployments
- Ops: incidents, monitoring, runbooks, access management
- Managers: sprint health, delivery metrics, planning
- Test all demos the day before AND 30 minutes before
- Always have a fallback (cached output, screenshot, pre-recorded gif)
- Demo numbering must be sequential with no gaps

## Constraints

- Never create slides without a matching script (they must align)
- Never put more than 6 elements on a slide
- Never use label headings ("Architecture", "Skills"), always assertions
- Never bounce between topics, group sequentially
- Always include fallbacks for every live demo
- Demos must focus on what the AUDIENCE does daily, not presenter's niche workflows
- If series: ensure clean content handoff between sessions (no overlap, clear teaser for next)
- Use python-pptx in a venv at /tmp/pptx-env (create if missing)
- After generating, ask: "is this concise, cohesive, compounding, incremental, sequential?" If no, fix before presenting.
- Tone: conversational, direct, confident. Not corporate. Not apologetic. Teaching, not showing off.
