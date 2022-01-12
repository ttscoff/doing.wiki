Many commands accept `--tag` and `--search` filters for tracking down entries in your doing file history or filtering which entries are shown.

Commands accepting tag/search filters: autotag, reset, note, select, cancel, finish, again, tags, tag, mark, show, last, view, archive, rotate, import.

## Tag Filtering

The `--tag` filter accepts two formats. First, it can take one or more tags separated by commas, e.g. `--tag doing,coding`. This will search for any entries tagged @doing OR @coding. To only show entries that have _both_ tags, add `--bool AND` to the command.

The `--bool` flag accepts `PATTERN` as an option. This is the default and doesn't need to be specified in most cases. When in this mode, the tag string uses tokens and allows for slightly more complex boolean combinations, e.g. `--tag 'project1 +coding -writing'`. Tags listed with no symbols are considered OR tags, as long as one of them exists on an entry, it will match. Tags prefixed with `+` are required, and all `+tags` must exist on an entry to match. Tags prefixed with `-` must not exist on an entry for it to match.

When using `--tag` filtering, @ symbols are unnecessary, but will be ignored if you use them. `--tag @doing,@coding` is the same as `--tag 'doing coding'`, and `--tag '+@doing'`, `--tag '@+doing'`, and `--tag '+doing'` all produce the same result. It's hard to mess it up.

When working with the `doing show` command --- which allows you to specify tags without using `--tag` by prefixing them with `@` in arguments to the command --- you can trigger the pattern matching by adding the tokens after the `@` symbol. For example, `doing show @+doing @-writing` would show entries tagged @doing but NOT tagged @writing.

See the section about wildcards below for fuzzy matching options.

## Search Filtering

By default, Doing uses "pattern" matching, which breaks a search into words, matches them individually in any order, and allows `+/-` tokens to include/exclude terms. You can change the matching algorithm in your [[Configuration]] by adjusting the search parameters.

```yaml
search:
  matching: pattern # pattern, fuzzy, or exact
  distance: 3       # distance allowed between letters when fuzzy matching
  case: smart       # sensitive, ignore, or smart
```

If search.matching is "pattern" (default) the `--search` flag also accepts a tokenized string similar to the PATTERN mode of tag filtering. A plain string with no tokens will be treated as an OR combination, entries matching any of the words in the search will match. Adding `+/-` symbols allows you to refine the search, and you can surround phrases in double quotes to require consecutive words to match. Quoted phrases can optionally have a `+` or `-` prefix. For example, `--search 'testing +"wildcard tag" +@doing'`. 

Alternatively, you can force exact string matching by starting your search with a single quote, e.g. `--search "'exact string to match"`. Case sensitivity is "smart" by default, meaning if your search string is all lowercase, then the matching will be case insensitive. If your search contains any uppercase letters, search will become case sensitive. With most commands you can force case sensitivity with `--case c` for case sensitive, or `--case i` for case insensitive.

You can also search with regular expressions by surrounding your search with slashes, e.g. `--search "/regul[ ra]+exp(?=ression)/"`. No flags allowed outside of the slashes; you can control case sensitivity with the `--case` flag.

## Wildcard Matching

Both tag and search filtering allow the use of wildcards. An asterisk (`*`) matches zero or more non-space characters (allows empty match), and a question mark (`?`) matches any single non-space character. So if I wanted to match tags @doing-dev-1, @doing-dev-2 and all of @work, @works, and @working, I could use `--tag '+doing-dev-? +work*'`.

When using wildcards in search strings, note that they do not match spaces. When using the tokenized search, each word is matched individually, and wildcards don't combine words. If you're searching for "wicked game", `wick*ame` won't work, but `wick* *ame` will (as would `gam? *cked` because order doesn't matter as of recent versions). You can always use regular expressions, though, and represent the search as `/wick.*?ame/`, which would definitely match it.