---
layout: page
title: "Doing - All Commands"
comments: false
footer: true
body_id: doingcommands
---
**doing: A CLI for a What Was I Doing system**

*v2.0.0*

## Table of Contents
{:.no_toc}

* Table of Contents
{:toc}

## Global Options

`--config_file arg`
: Use a specific configuration file
: *Default Value:* `/Users/ttscoff/.doingrc`

`-f|--doing_file arg`
: Specify a different doing_file
: *Default Value:* `None`

`-d|--debug`
: Output debug messages

`--help`
: Show this message

`--[no-]notes`
: Output notes if included in the template

`--stdout`
: Send results report to STDOUT instead of STDERR

`--version`
: Display the program version

`-x|--[no-]noauto`
: Exclude auto tags and default tags

## Commands

### add_section  SECTION_NAME {#add_section}

**Add a new section to the "doing" file**{:.description}

### again (*or* resume) {#again}

**Repeat last entry as new entry**{:.description}

##### Options

`--bool BOOLEAN`
: Boolean used to combine multiple tags
: *Default Value:* `AND`
: *Must Match:* `(?i-mx:^(?:and|all|any|or|not|none)$)`

`--in SECTION_NAME`
: Add new entry to section (default: same section as repeated entry)
: *Default Value:* `None`

`-n|--note TEXT`
: Note
: *Default Value:* `None`

`-s|--section NAME`
: Section
: *Default Value:* `All`

`--search QUERY`
: Repeat last entry matching search. Surround with slashes for regex (e.g. "/query/").
: *Default Value:* `None`

`--tag TAG`
: Repeat last entry matching tags. Combine multiple tags with a comma.
: *Default Value:* `None`

### archive  SECTION_NAME {#archive}

**Move entries between sections**{:.description}

##### Options

`--before DATE_STRING`
: Archive entries older than date
    (Flexible date format, e.g. 1/27/2021, 2020-07-19, or Monday 3pm)

: *Default Value:* `None`

`--bool BOOLEAN`
: Tag boolean (AND\|OR\|NOT)
: *Default Value:* `AND`
: *Must Match:* `(?i-mx:^(?:and|all|any|or|not|none)$)`

`-k|--keep X`
: How many items to keep (ignored if archiving by tag or search)
: *Default Value:* `None`
: *Must Match:* `(?-mix:^\d+$)`

`--search QUERY`
: Search filter
: *Default Value:* `None`

`-t|--to SECTION_NAME`
: Move entries to
: *Default Value:* `Archive`

`--tag TAG`
: Tag filter, combine multiple tags with a comma. Added for compatibility with other commands.
: *Default Value:* `None`

`--[no-]label`
: Label moved items with @from(SECTION_NAME)

### cancel  COUNT {#cancel}

**End last X entries with no time tracked**{:.description}

Adds @done tag without datestamp so no elapsed time is recorded. Alias for `doing finish --no-date`.

##### Options

`--bool BOOLEAN`
: Boolean (AND\|OR\|NOT) with which to combine multiple tag filters
: *Default Value:* `AND`
: *Must Match:* `(?i-mx:^(?:and|all|any|or|not|none)$)`

`-s|--section NAME`
: Section
: *Default Value:* `None`

`--tag TAG`
: Cancel the last X entries containing TAG. Separate multiple tags with comma (--tag=tag1,tag2)
: *Default Value:* `None`

`-a|--archive`
: Archive entries

`-u|--unfinished`
: Cancel last entry (or entries) not already marked @done

### choose {#choose}

**Select a section to display from a menu**{:.description}

### colors {#colors}

**List available color variables for configuration templates and views**{:.description}

### config {#config}

**Edit the configuration file**{:.description}

##### Options

`-a APP_NAME`
: Application to use
: *Default Value:* `None`

`-b BUNDLE_ID`
: Application bundle id to use
: *Default Value:* `None`

`-e|--editor EDITOR`
: Editor to use
: *Default Value:* `None`

`-u|--update`
: Update config file with missing configuration options

`-x`
: Use the config_editor_app defined in ~/.doingrc (Sublime Text)

### done (*or* did)  ENTRY {#done}

**Add a completed item with @done(date). No argument finishes last entry.**{:.description}

##### Options

`--at DATE_STRING`
: Set finish date to specific date/time (natural langauge parsed, e.g. --at=1:30pm). If used, ignores --back. Used with --took, backdates start date
: *Default Value:* `None`

`-b|--back DATE_STRING`
: Backdate start date by interval [4pm\|20m\|2h\|yesterday noon]
: *Default Value:* `None`

`-s|--section NAME`
: Section
: *Default Value:* `None`

`-t|--took INTERVAL`
: Set completion date to start date plus interval (XX[mhd] or HH:MM). If used without the --back option, the start date will be moved back to allow the completion date to be the current time.
: *Default Value:* `None`

`-a|--archive`
: Immediately archive the entry

`--[no-]date`
: Include date

`-e|--editor`
: Edit entry with /Users/ttscoff/scripts/editor.sh

`-r|--remove`
: Remove @done tag

### finish  COUNT {#finish}

**Mark last X entries as @done**{:.description}

Marks the last X entries with a @done tag and current date. Does not alter already completed entries.

##### Options

`--at DATE_STRING`
: Set finish date to specific date/time (natural langauge parsed, e.g. --at=1:30pm). If used, ignores --back.
: *Default Value:* `None`

`-b|--back DATE_STRING`
: Backdate completed date to date string [4pm\|20m\|2h\|yesterday noon]
: *Default Value:* `None`

`--bool BOOLEAN`
: Boolean (AND\|OR\|NOT) with which to combine multiple tag filters
: *Default Value:* `AND`
: *Must Match:* `(?i-mx:^(?:and|all|any|or|not|none)$)`

`-s|--section NAME`
: Section
: *Default Value:* `None`

`--search QUERY`
: Finish the last X entries matching search filter, surround with slashes for regex (e.g. "/query.*/")
: *Default Value:* `None`

`-t|--took INTERVAL`
: Set the completed date to the start date plus XX[hmd]
: *Default Value:* `None`

`--tag TAG`
: Finish the last X entries containing TAG. Separate multiple tags with comma (--tag=tag1,tag2), combine with --bool
: *Default Value:* `None`

`-a|--archive`
: Archive entries

`--auto`
: Auto-generate finish dates from next entry's start time. Automatically generate completion dates 1 minute before next item (in any section) began. --auto overrides the --date and --back parameters.

`--[no-]date`
: Include date

`-u|--unfinished`
: Finish last entry (or entries) not already marked @done

### grep (*or* search)  SEARCH_PATTERN {#grep}

**Search for entries**{:.description}

Search all sections (or limit to a single section) for entries matching text or regular expression. Normal strings are fuzzy matched.

To search with regular expressions, single quote the string and surround with slashes: `doing search '/\bm.*?x\b/'`

##### Options

`--after DATE_STRING`
: Constrain search to entries newer than date
: *Default Value:* `None`

`--before DATE_STRING`
: Constrain search to entries older than date
: *Default Value:* `None`

`-o|--output FORMAT`
: Output to export format (csv\|doing\|html\|markdown\|say\|taskpaper\|template\|timeline)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:csv|html?|web(?:page)?|json|time(?:line)?|markdown|mk?d|gfm|task(?:paper)?|tp|template|doing|template|doing|say(?:it)?)$)`

`-s|--section NAME`
: Section
: *Default Value:* `All`

`--tag_sort KEY`
: Sort tags by (name\|time)
: *Default Value:* `name`
: *Must Match:* `(?i-mx:^(?:name|time)$)`

`-i|--interactive`
: Display an interactive menu of results to perform further operations

`--only_timed`
: Only show items with recorded time intervals

`-t|--[no-]times`
: Show time intervals on @done tasks

`--totals`
: Show intervals with totals at the end of output

### help  command {#help}

**Shows a list of commands or help for one command**{:.description}

Gets help for the application or its commands. Can also list the commands in a way helpful to creating a bash-style completion function

##### Options

`-c`
: List commands one per line, to assist with shell completion

### import  PATH {#import}

**Import entries from an external source**{:.description}

Imports entries from other sources. Currently only handles JSON reports exported from Timing.app.

##### Options

`--end DAYS`
: Import entries before X days ago, ignoring newer entries. Only valid if import plugin has implemented date range filtering.
: *Default Value:* `0`
: *Must Match:* `(?-mix:^\d+$)`

`-f|--from DATE_OR_RANGE`
: Date range to import. Date range argument should be quoted. Date specifications can be natural language.
    To specify a range, use "to" or "through": `--from "monday to friday"` or `--from 10/1 to 10/31`.

    Has no effect unless the import plugin has implemented date range filtering.

: *Default Value:* `None`

`--prefix PREFIX`
: Prefix entries with
: *Default Value:* `None`

`-s|--section NAME`
: Target section
: *Default Value:* `None`

`--start DAYS`
: Import entries after X days ago, ignoring older entries. Only valid if import plugin has implemented date range filtering.
: *Default Value:* `30`
: *Must Match:* `(?-mix:^\d+$)`

`--tag TAGS`
: Tag all imported entries
: *Default Value:* `None`

`--type TYPE`
: Import type
: *Default Value:* `timing`

`--[no-]autotag`
: Autotag entries

`--[no-]overlap`
: Allow entries that overlap existing times

### last {#last}

**Show the last entry, optionally edit**{:.description}

##### Options

`--bool BOOLEAN`
: Tag boolean
: *Default Value:* `AND`
: *Must Match:* `(?i-mx:^(?:and|all|any|or|not|none)$)`

`-s|--section NAME`
: Specify a section
: *Default Value:* `All`

`--search QUERY`
: Search filter, surround with slashes for regex (/query/)
: *Default Value:* `None`

`--tag TAG`
: Tag filter, combine multiple tags with a comma.
: *Default Value:* `None`

`-e|--editor`
: Edit entry with /Users/ttscoff/scripts/editor.sh

### later  ENTRY {#later}

**Add an item to the Later section**{:.description}

##### Options

`-b|--back DATE_STRING`
: Backdate start time to date string [4pm\|20m\|2h\|yesterday noon]
: *Default Value:* `None`

`-n|--note TEXT`
: Note
: *Default Value:* `None`

`-e|--editor`
: Edit entry with /Users/ttscoff/scripts/editor.sh

### mark (*or* flag) {#mark}

**Mark last entry as highlighted**{:.description}

##### Options

`-s|--section NAME`
: Section
: *Default Value:* `None`

`-r|--remove`
: Remove mark

`-u|--unfinished`
: Mark last entry not marked @done

### meanwhile  ENTRY {#meanwhile}

**Finish any running @meanwhile tasks and optionally create a new one**{:.description}

##### Options

`-b|--back DATE_STRING`
: Backdate start date for new entry to date string [4pm\|20m\|2h\|yesterday noon]
: *Default Value:* `None`

`-n|--note TEXT`
: Note
: *Default Value:* `None`

`-s|--section NAME`
: Section
: *Default Value:* `None`

`-a|--[no-]archive`
: Archive previous @meanwhile entry

`-e|--editor`
: Edit entry with /Users/ttscoff/scripts/editor.sh

### note  NOTE_TEXT {#note}

**Add a note to the last entry**{:.description}

If -r is provided with no other arguments, the last note is removed. If new content is specified through arguments or STDIN, any previous note will be replaced with the new one.

 Use -e to load the last entry in a text editor where you can append a note.

##### Options

`-s|--section NAME`
: Section
: *Default Value:* `All`

`-e|--editor`
: Edit entry with /Users/ttscoff/scripts/editor.sh

`-r|--remove`
: Replace/Remove last entry's note (default append)

### now (*or* next)  ENTRY {#now}

**Add an entry**{:.description}

##### Options

`-b|--back DATE_STRING`
: Backdate start time [4pm\|20m\|2h\|yesterday noon]
: *Default Value:* `None`

`-n|--note TEXT`
: Note
: *Default Value:* `None`

`-s|--section NAME`
: Section
: *Default Value:* `None`

`-e|--editor`
: Edit entry with /Users/ttscoff/scripts/editor.sh

`-f|--finish_last`
: Timed entry, marks last entry in section as @done

### on  DATE_STRING {#on}

**List entries for a date**{:.description}

Date argument can be natural language. "thursday" would be interpreted as "last thursday,"

and "2d" would be interpreted as "two days ago." If you use "to" or "through" between two dates,

it will create a range.

##### Options

`-o|--output FORMAT`
: Output to export format (csv\|doing\|html\|markdown\|say\|taskpaper\|template\|timeline)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:csv|html?|web(?:page)?|json|time(?:line)?|markdown|mk?d|gfm|task(?:paper)?|tp|template|doing|template|doing|say(?:it)?)$)`

`-s|--section NAME`
: Section
: *Default Value:* `All`

`--tag_sort KEY`
: Sort tags by (name\|time)
: *Default Value:* `name`
: *Must Match:* `(?i-mx:^(?:name|time)$)`

`-t|--[no-]times`
: Show time intervals on @done tasks

`--totals`
: Show time totals at the end of output

### open {#open}

**Open the "doing" file in an editor**{:.description}

`doing open` defaults to using the editor_app setting in /Users/ttscoff/.doingrc (Taskpaper)
##### Options

`-a|--app APP_NAME`
: Open with app name
: *Default Value:* `None`

`-b|--bundle_id BUNDLE_ID`
: Open with app bundle id
: *Default Value:* `None`

`-e|--editor`
: Open with $EDITOR (/Users/ttscoff/scripts/editor.sh)

### recent  COUNT {#recent}

**List recent entries**{:.description}

##### Options

`-s|--section NAME`
: Section
: *Default Value:* `All`

`--tag_sort KEY`
: Sort tags by (name\|time)
: *Default Value:* `name`
: *Must Match:* `(?i-mx:^(?:name|time)$)`

`-t|--[no-]times`
: Show time intervals on @done tasks

`--totals`
: Show intervals with totals at the end of output

### rotate {#rotate}

**Move entries to archive file**{:.description}

##### Options

`--before DATE_STRING`
: Rotate entries older than date
    (Flexible date format, e.g. 1/27/2021, 2020-07-19, or Monday 3pm)

: *Default Value:* `None`

`--bool BOOLEAN`
: Tag boolean (AND\|OR\|NOT)
: *Default Value:* `AND`
: *Must Match:* `(?i-mx:^(?:and|all|any|or|not|none)$)`

`-k|--keep X`
: How many items to keep in each section (most recent)
: *Default Value:* `None`
: *Must Match:* `(?-mix:^\d+$)`

`-s|--section SECTION_NAME`
: Section to rotate
: *Default Value:* `All`

`--search QUERY`
: Search filter
: *Default Value:* `None`

`--tag TAG`
: Tag filter, combine multiple tags with a comma. Added for compatibility with other commands.
: *Default Value:* `None`

### sections {#sections}

**List sections**{:.description}

##### Options

`-c|--[no-]column`
: List in single column

### select {#select}

**Display an interactive menu to perform operations (requires fzf)**{:.description}

List all entries and select with typeahead fuzzy matching.

Multiple selections are allowed, hit tab to add the highlighted entry to the selection. Return processes the selected entries.

##### Options

`-m|--move SECTION`
: Move selected items to section
: *Default Value:* `None`

`-o|--output FORMAT`
: Output entries to format (csv\|doing\|html\|markdown\|say\|taskpaper\|template\|timeline)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:csv|html?|web(?:page)?|json|time(?:line)?|markdown|mk?d|gfm|task(?:paper)?|tp|template|doing|template|doing|say(?:it)?)$)`

`-q|--query QUERY`
: Initial search query for filtering. Matching is fuzzy. For exact matching, start query with a single quote, e.g. `--query "'search"
: *Default Value:* `None`

`-s|--section SECTION`
: Select from a specific section
: *Default Value:* `None`

`--save_to FILE`
: Save selected entries to file using --output format
: *Default Value:* `None`

`-t|--tag TAG`
: Tag selected entries
: *Default Value:* `None`

`-a|--archive`
: Archive selected items

`-c|--cancel`
: Cancel selected items (add @done without timestamp)

`-d|--delete`
: Delete selected items

`-e|--editor`
: Edit selected item(s)

`-f|--finish`
: Add @done with current time to selected item(s)

`--flag`
: Add flag to selected item(s)

`--force`
: Perform action without confirmation.

`--[no-]menu`
: Use --no-menu to skip the interactive menu. Use with --query to filter items and act on results automatically. Test with `--output doing` to preview matches.

`-r|--remove`
: Reverse -c, -f, --flag, and -t (remove instead of adding)

### show  [SECTION|@TAGS] {#show}

**List all entries**{:.description}

The argument can be a section name, @tag(s) or both. "pick" or "choose" as an argument will offer a section menu.

##### Options

`-a|--age AGE`
: Age (oldest\|newest)
: *Default Value:* `newest`

`--after DATE_STRING`
: View entries newer than date
: *Default Value:* `None`

`-b|--bool BOOLEAN`
: Tag boolean (AND,OR,NOT)
: *Default Value:* `OR`
: *Must Match:* `(?i-mx:^(?:and|all|any|or|not|none)$)`

`--before DATE_STRING`
: View entries older than date
: *Default Value:* `None`

`-c|--count MAX`
: Max count to show
: *Default Value:* `0`

`-f|--from DATE_OR_RANGE`
: Date range to show, or a single day to filter date on.
    Date range argument should be quoted. Date specifications can be natural language.

    To specify a range, use "to" or "through": `doing show --from "monday to friday"`

: *Default Value:* `None`

`-o|--output FORMAT`
: Output to export format (csv\|doing\|html\|markdown\|say\|taskpaper\|template\|timeline)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:csv|html?|web(?:page)?|json|time(?:line)?|markdown|mk?d|gfm|task(?:paper)?|tp|template|doing|template|doing|say(?:it)?)$)`

`-s|--sort ORDER`
: Sort order (asc/desc)
: *Default Value:* `asc`
: *Must Match:* `(?i-mx:^(?:a(?:sc)?|d(?:esc)?)$)`

`--search QUERY`
: Search filter, surround with slashes for regex (/query/)
: *Default Value:* `None`

`--tag TAG`
: Tag filter, combine multiple tags with a comma. Added for compatibility with other commands.
: *Default Value:* `None`

`--tag_order DIRECTION`
: Tag sort direction (asc\|desc)
: *Default Value:* `asc`
: *Must Match:* `(?i-mx:^(?:a(?:sc)?|d(?:esc)?)$)`

`--tag_sort KEY`
: Sort tags by (name\|time)
: *Default Value:* `name`
: *Must Match:* `(?i-mx:^(?:name|time))`

`--only_timed`
: Only show items with recorded time intervals

`-t|--[no-]times`
: Show time intervals on @done tasks

`--totals`
: Show intervals with totals at the end of output

### since  DATE_STRING {#since}

**List entries since a date**{:.description}

Date argument can be natural language and are always interpreted as being in the past. "thursday" would be interpreted as "last thursday,"

and "2d" would be interpreted as "two days ago."

##### Options

`-o|--output FORMAT`
: Output to export format (csv\|doing\|html\|markdown\|say\|taskpaper\|template\|timeline)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:csv|html?|web(?:page)?|json|time(?:line)?|markdown|mk?d|gfm|task(?:paper)?|tp|template|doing|template|doing|say(?:it)?)$)`

`-s|--section NAME`
: Section
: *Default Value:* `All`

`--tag_sort KEY`
: Sort tags by (name\|time)
: *Default Value:* `name`
: *Must Match:* `(?i-mx:^(?:name|time)$)`

`-t|--[no-]times`
: Show time intervals on @done tasks

`--totals`
: Show time totals at the end of output

### tag  TAG... {#tag}

**Add tag(s) to last entry**{:.description}

Add (or remove) tags from the last entry, or from multiple entries

          (with `--count`), entries matching a search (with `--search), or entries

          containing another tag (with `--tag`).

          When removing tags with `-r`, wildcards are allowed (`*` to match

          multiple characters, `?` to match a single character). With `--regex`,

          regular expressions will be interpreted instead of wildcards.

          For all tag removals the match is case insensitive by default, but if

          the tag search string contains any uppercase letters, the match will

          become case sensitive automatically.

          Tag name arguments do not need to be prefixed with @.

##### Options

`--bool BOOLEAN`
: Boolean (AND\|OR\|NOT) with which to combine multiple tag filters
: *Default Value:* `AND`
: *Must Match:* `(?i-mx:^(?:and|all|any|or|not|none)$)`

`-c|--count COUNT`
: How many recent entries to tag (0 for all)
: *Default Value:* `1`

`--rename ORIG_TAG`
: Replace existing tag with tag argument, wildcards (*,?) allowed, or use with --regex
: *Default Value:* `None`

`-s|--section SECTION_NAME`
: Section
: *Default Value:* `All`

`--search QUERY`
: Tag entries matching search filter, surround with slashes for regex (e.g. "/query.*/")
: *Default Value:* `None`

`--tag TAG`
: Tag the last X entries containing TAG. Separate multiple tags with comma (--tag=tag1,tag2), combine with --bool
: *Default Value:* `None`

`-a|--autotag`
: Autotag entries based on autotag configuration in ~/.doingrc

`-d|--date`
: Include current date/time with tag

`--force`
: Don't ask permission to tag all entries when count is 0

`-r|--remove`
: Remove given tag(s)

`--regex`
: Interpret tag string as regular expression (with --remove)

`-u|--unfinished`
: Tag last entry (or entries) not marked @done

### template  TYPE {#template}

**Output HTML, CSS, and Markdown (ERB) templates for customization**{:.description}

Templates are printed to STDOUT for piping to a file. Save them and use them in the configuration file under html_template.

 Example `doing template haml > ~/styles/my_doing.haml`

##### Options

`-l|--[no-]list`
: List all available templates

### today {#today}

**List entries from today**{:.description}

##### Options

`--after TIME_STRING`
: View entries after specified time (e.g. 8am, 12:30pm, 15:00)
: *Default Value:* `None`

`--before TIME_STRING`
: View entries before specified time (e.g. 8am, 12:30pm, 15:00)
: *Default Value:* `None`

`-o|--output FORMAT`
: Output to export format (csv\|doing\|html\|markdown\|say\|taskpaper\|template\|timeline)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:csv|html?|web(?:page)?|json|time(?:line)?|markdown|mk?d|gfm|task(?:paper)?|tp|template|doing|template|doing|say(?:it)?)$)`

`-s|--section NAME`
: Specify a section
: *Default Value:* `All`

`--tag_sort KEY`
: Sort tags by (name\|time)
: *Default Value:* `name`
: *Must Match:* `(?i-mx:^(?:name|time)$)`

`-t|--[no-]times`
: Show time intervals on @done tasks

`--totals`
: Show time totals at the end of output

### undo {#undo}

**Undo the last change to the doing_file**{:.description}

##### Options

`-f|--file PATH`
: Specify alternate doing file
: *Default Value:* `None`

### view  VIEW_NAME {#view}

**Display a user-created view**{:.description}

Command line options override view configuration

##### Options

`--after DATE_STRING`
: View entries newer than date
: *Default Value:* `None`

`-b|--bool BOOLEAN`
: Tag boolean (AND,OR,NOT)
: *Default Value:* `OR`
: *Must Match:* `(?i-mx:^(?:and|all|any|or|not|none)$)`

`--before DATE_STRING`
: View entries older than date
: *Default Value:* `None`

`-c|--count COUNT`
: Count to display
: *Default Value:* `None`
: *Must Match:* `(?-mix:^\d+$)`

`-o|--output FORMAT`
: Output to export format (csv\|doing\|html\|markdown\|say\|taskpaper\|template\|timeline)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:csv|html?|web(?:page)?|json|time(?:line)?|markdown|mk?d|gfm|task(?:paper)?|tp|template|doing|template|doing|say(?:it)?)$)`

`-s|--section NAME`
: Section
: *Default Value:* `None`

`--search QUERY`
: Search filter, surround with slashes for regex (/query/)
: *Default Value:* `None`

`--tag TAG`
: Tag filter, combine multiple tags with a comma.
: *Default Value:* `None`

`--tag_order DIRECTION`
: Tag sort direction (asc\|desc)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:a(?:sc)?|d(?:esc)?)$)`

`--tag_sort KEY`
: Sort tags by (name\|time)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:name|time)$)`

`--[no-]color`
: Include colors in output

`--only_timed`
: Only show items with recorded time intervals (override view settings)

`-t|--[no-]times`
: Show time intervals on @done tasks

`--totals`
: Show intervals with totals at the end of output

### views {#views}

**List available custom views**{:.description}

##### Options

`-c|--[no-]column`
: List in single column

### yesterday {#yesterday}

**List entries from yesterday**{:.description}

##### Options

`--after TIME_STRING`
: View entries after specified time (e.g. 8am, 12:30pm, 15:00)
: *Default Value:* `None`

`--before TIME_STRING`
: View entries before specified time (e.g. 8am, 12:30pm, 15:00)
: *Default Value:* `None`

`-o|--output FORMAT`
: Output to export format (csv\|doing\|html\|markdown\|say\|taskpaper\|template\|timeline)
: *Default Value:* `None`
: *Must Match:* `(?i-mx:^(?:csv|html?|web(?:page)?|json|time(?:line)?|markdown|mk?d|gfm|task(?:paper)?|tp|template|doing|template|doing|say(?:it)?)$)`

`-s|--section NAME`
: Specify a section
: *Default Value:* `All`

`--tag_order DIRECTION`
: Tag sort direction (asc\|desc)
: *Default Value:* `asc`
: *Must Match:* `(?i-mx:^(?:a(?:sc)?|d(?:esc)?)$)`

`--tag_sort KEY`
: Sort tags by (name\|time)
: *Default Value:* `name`
: *Must Match:* `(?i-mx:^(?:name|time)$)`

`-t|--[no-]times`
: Show time intervals on @done tasks

`--totals`
: Show time totals at the end of output

## Default Command: [`recent`](#recent)

