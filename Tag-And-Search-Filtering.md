Many commands accept `--tag` and `--search` filters for tracking down entries in your doing file history or filtering which entries are shown.

Commands accepting tag/search filters: autotag, reset, note, select, cancel, finish, again, tags, tag, mark, show, last, view, archive, rotate, import.

## Tag Filtering

The `--tag` filter accepts two formats. First, it can take one or more tags separated by commas, e.g. `--tag doing,coding`. This will search for any entries tagged @doing OR @coding. To only show entries that have _both_ tags, add `--bool AND` to the command.

The `--bool` flag accepts `PATTERN` as an option. This is the default and doesn't need to be specified in most cases. When in this mode, the tag string uses tokens and allows for slightly more complex boolean combinations, e.g. `--tag 'project1 +coding -writing'`. Tags listed with no symbols are considered OR tags, as long as one of them exists on an entry, it will match. Tags prefixed with `+` are required, and all `+tags` must exist on an entry to match. Tags prefixed with `-` must not exist on an entry for it to match.

When using `--tag` filtering, @ symbols are unnecessary, but will be ignored if you use them. `--tag @doing,@coding` is the same as `--tag 'doing coding'`, and `--tag '+@doing'`, `--tag '@+doing'`, and `--tag '+doing'` all produce the same result. It's hard to mess it up.

When working with the `doing show` command --- which allows you to specify tags without using `--tag` by prefixing them with `@` in arguments to the command --- you can trigger the pattern matching by adding the tokens after the `@` symbol. For example, `doing show @+doing @-writing` would show entries tagged @doing but NOT tagged @writing.

See the section about wildcards below for fuzzy matching options.

Note that when searching for the @done tag, entries matching never_finish filters will be treated as if they have a @done tag.

### Filter by Tag Values

Tags can have values in parenthesis after the tag. For example, the value of the @done tag is a date, i.e. `@done(2021-01-15 12:00)`.

You can use tag values when displaying entries by including the `--val QUERY` flag. The QUERY consists of a tag name, a comparator, and a value. For example, to find all entries with a @done date in the last two weeks, you could use `doing show --val "done < 2 weeks ago"`. Multiple `--val` flags can be used in a single command. By default these are combined and all value queries must succeed for an entry to be shown. You can change this using `--bool OR` to match on any of the queries, or `--bool NOT` to skip matching queries. In most cases you can also use `--not` to invert the results.

For numeric/date comparisons, you can use `<` (less than), `>` (greater than), `>=` (greater than or equal), `<=` (less than or equal), or `==` (equal). For date comparisons, natural language is processed, so you can use `done < fri at 5pm` and it will find all entries with a done date before Friday at 5pm. Numeric comparisons allow decimals, and percent symbols are ignored. `progress < 50%` would still match `@progress(45)`.

For string comparisons, you can use `==` (full string match), `^=` (starts with), `$=` (ends with), and `*=` (partial match). All string comparisons are case insensitive, and you can use wildcards (? and *) in the value (e.g. `--val "project == proj*"`). You can also use basic regular expression syntax (but not ? or *, as those are reserved for wildcards), so if you wanted to match @atag(value1) and @atag(value3), you could use `atag == value[13]`. Prefix with `!` to negate match.

#### Filtering by Properties

The `--val` filter can also be used against properties of the entries, including:

- date, time: Compare against the start date of the entry. If the comparison value is just a time, then the entries will be filtered by time ignoring date
- elapsed, duration: either its interval (the time between start and @done dates) or its duration (for unfinished entries). Use `--val 'interval > 2h'`, where `2h` is any increment of time specified in XdXhXm format, e.g. `2h30m`. Comparison can be any mathematical operator.
- title, note, text: Use string comparisons against the title, the note, or text (combined title and note). Accepts `*=` (contains), `^=` (begins with), `$=` (ends with), or `==` (exact match). Comparisons are case insensitive. Wildcards allowed, prefix with `!` to negate match.

Multiple property comparisons can be combined. To see all matching entries between 10am and 2pm across all dates, you would use `doing show --val 'time >= 10am' --val 'time <= 2pm'`.

## Search Filtering

By default, Doing uses "pattern" matching, which breaks a search into words, matches them individually in any order, and allows `+/-` tokens to include/exclude terms. You can change the matching algorithm in your [[Configuration]] by adjusting the search parameters.

```yaml
search:
  matching: pattern # pattern, fuzzy, or exact
  distance: 3       # distance allowed between letters when fuzzy matching
  case: smart       # sensitive, ignore, or smart
```

If search.matching is "pattern" (default) the `--search` flag also accepts a tokenized string similar to the PATTERN mode of tag filtering. A plain string with no tokens will be treated as an OR combination, entries matching any of the words in the search will match. Adding `+/-` symbols allows you to refine the search, and you can surround phrases in double quotes to require consecutive words to match. Quoted phrases can optionally have a `+` or `-` prefix. For example, `--search 'testing +"wildcard tag" +@doing'`. 

When using the `doing search` command with PATTERN matching, you may want to use a negative match as the first argument, which will cause errors as it will be interpreted as a flag. To avoid this, use `--` in the command to end option processing and treat everything after it as arguments:

	doing search --from 'saturday to sunday' -i -- -@freetime

Alternatively, you can force exact string matching by starting your search with a single quote, e.g. `--search "'exact string to match"`. Case sensitivity is "smart" by default, meaning if your search string is all lowercase, then the matching will be case insensitive. If your search contains any uppercase letters, search will become case sensitive. With most commands you can force case sensitivity with `--case c` for case sensitive, or `--case i` for case insensitive.

You can also search with regular expressions by surrounding your search with slashes, e.g. `--search "/regul[ ra]+exp(?=ression)/"`. No flags (e.g. `/s$/is` ) are allowed; you can control case sensitivity with the `--case` flag.


## Wildcard Matching

Both tag and search filtering allow the use of wildcards. An asterisk (`*`) matches zero or more non-space characters (allows empty match), and a question mark (`?`) matches any single non-space character. So if I wanted to match tags @doing-dev-1, @doing-dev-2 and all of @work, @works, and @working, I could use `--tag '+doing-dev-? +work*'`.

When using wildcards in search strings, note that they do not match spaces. When using the tokenized (pattern) search, each word is matched individually, and wildcards don't combine words. If you're searching for "wicked game", `wick*ame` won't work, but `wick* *ame` will (as would `gam? *cked` because order doesn't matter). You can always use regular expressions, though, and represent the search as `/wick.*?ame/`, which would definitely match it.

## Highlighting Search Results

You can enable highlighting of search results in the console output by adding a key to your config's search section:

```yaml
search:
  highlight: true
```

Commands that implement searching also accept a `--[no-]hilite` flag which can be used to negate the default setting.
