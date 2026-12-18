# Spec Delta

## Purpose

Enable CodeFlow to automatically discover and understand unknown programming languages through AI-driven research, generating analysis skills dynamically without requiring pre-configured language knowledge.

## ADDED Requirements

### Requirement: Adaptive language identification without hardcoded languages

The system SHALL identify unknown programming languages by analyzing code content through Claude AI, without relying on hardcoded language lists, keyword dictionaries, or extension mappings. The identification process SHALL work for any language that Claude can recognize.

#### Scenario: Encounter completely unknown file extension
- **WHEN** CodeFlow processes a file with an extension it has never seen before (e.g., `.lisp`, `.zig`, `.jl`)
- **THEN** the system triggers the ReAct loop to research the language from code content alone
- **AND** no hardcoded language names are referenced during identification

#### Scenario: Identify language purely from code analysis
- **WHEN** ReAct Step 2 analyzes code content
- **THEN** it uses Claude AI to determine the programming language
- **AND** the determination is based on syntactic features, keywords, and patterns visible in the code
- **AND** no pre-existing language list is consulted

### Requirement: Five-step ReAct research loop

The system SHALL execute a five-step Reasoning + Acting loop to research unknown languages: (1) analyze file content patterns, (2) identify language using Claude, (3) research language characteristics, (4) extract code patterns, (5) generate analysis instructions. Each step SHALL record thought, action, and observation.

#### Scenario: Complete ReAct loop execution
- **WHEN** analyzing an unknown language file
- **THEN** the system completes all five ReAct steps in sequence
- **AND** each step records its thought, action, and observation
- **AND** the loop produces a research report documenting the entire process

#### Scenario: Step 2 uses Claude for language identification
- **WHEN** Step 2 (identify language) executes
- **THEN** it sends the code sample to Claude AI
- **AND** Claude determines the programming language
- **AND** the determination includes the language name and confidence reasoning

### Requirement: Generate analysis skill from research

The system SHALL generate a Claude Code skill file that documents the researched language's characteristics, enabling future code analysis in that language.

#### Scenario: Skill generation after research
- **WHEN** ReAct completes research on an unknown language
- **THEN** the system generates a skill file named `language-analyzer-{language}-react.md`
- **AND** the skill includes language characteristics from Steps 1-5
- **AND** the skill includes analysis instructions for that language

#### Scenario: Skill contains essential language information
- **WHEN** a skill file is generated
- **THEN** it documents: entry points, control flow structures, function/procedure keywords, import/module patterns, comment syntax
- **AND** it includes code analysis steps tailored to that language

### Requirement: Cache discovered languages for reuse

The system SHALL cache generated skills and recognize previously-discovered languages on subsequent file analyses, skipping the ReAct loop for known languages.

#### Scenario: Second analysis of same language skips ReAct
- **WHEN** processing a file in a language that was researched previously
- **THEN** the system finds the cached skill from that prior research
- **AND** it uses the cached skill for analysis
- **AND** it does NOT re-run the ReAct loop

#### Scenario: Extension-to-language mapping from cached skills
- **WHEN** detecting the language of a file
- **THEN** the system checks if a cached skill exists for that file extension
- **AND** if found, it returns the language immediately
- **AND** no ReAct research is triggered

### Requirement: Language-specific code analyzers for known languages

The system SHALL provide native language-specific analyzers for supported languages, enabling efficient extraction of functions, control flow, and program structure through direct code analysis rather than generic AI approaches.

#### Scenario: Analyze code in supported language
- **WHEN** analyzing a file in a supported language (Python, Lua, Fortran, Haskell, Perl, Assembly, Pascal, Lisp, ALGOL 60)
- **THEN** the system routes to the language-specific analyzer
- **AND** the analyzer extracts functions, control flow, and structure
- **AND** results are returned in standard AnalysisResult format with complete CFG data

#### Scenario: Extract functions from supported language
- **WHEN** a language-specific analyzer processes code
- **THEN** it identifies all function/procedure/method definitions
- **AND** it returns function names, line numbers, and source locations
- **AND** it identifies entry points (main functions, program start)
- **AND** it tracks function calls and dependencies

#### Scenario: Build control flow graph from analysis
- **WHEN** a language-specific analyzer processes control flow structures
- **THEN** it identifies conditionals (if/then/else, switch)
- **AND** it identifies loops (for, while, repeat)
- **AND** it tracks decision points (true/false branches)
- **AND** it builds CFG nodes and edges representing execution paths

#### Scenario: Automatic language detection and routing
- **WHEN** AnalyzerDispatcher receives a file to analyze
- **THEN** it detects the language from file extension
- **AND** it automatically selects the appropriate language-specific analyzer
- **AND** analysis completes using the native analyzer
- **AND** analysis results include complete control flow information

### Requirement: Extensible analyzer framework with built-in and dynamic language support

The system SHALL provide native analyzers for common languages (Python, Lua, Fortran, Haskell, Perl, Assembly, Pascal, Lisp, ALGOL 60) while maintaining ability to discover and analyze unknown languages through the ReAct loop.

#### Scenario: Built-in analyzers for supported languages
- **WHEN** CodeFlow processes a file in a supported language
- **THEN** the system uses the corresponding built-in analyzer
- **AND** language detection works via file extension mapping
- **AND** analysis completes efficiently using native parsing

#### Scenario: Unknown language triggers ReAct discovery
- **WHEN** encountering a file in an unsupported language
- **THEN** LanguageDetector returns None (no built-in analyzer)
- **AND** AnalyzerDispatcher routes to GenericAnalyzer
- **AND** GenericAnalyzer triggers the ReAct loop for discovery
- **AND** future files in that language use the cached research

#### Scenario: New language integration without code changes
- **WHEN** a new language-specific analyzer is implemented
- **THEN** it is registered with AnalyzerRegistry
- **AND** language file extensions are added to LanguageDetector
- **AND** the system automatically routes files to the new analyzer
- **AND** no changes to dispatcher or core logic are needed

### Requirement: Research report and confidence tracking

The system SHALL provide a research report documenting how a language was identified, including confidence levels and the reasoning from each ReAct step.

#### Scenario: Research report shows reasoning
- **WHEN** ReAct completes language research
- **THEN** the report includes all five steps with their thoughts, actions, and observations
- **AND** the report includes the language identification confidence
- **AND** the report is included in the analysis result

#### Scenario: Confidence indicates reliability
- **WHEN** Claude identifies a language in Step 2
- **THEN** it provides confidence reasoning
- **AND** this confidence is recorded in the skill and report
- **AND** very low confidence can be used to flag uncertain identifications

