#!/usr/bin/env ruby
infile = File.expand_path('commands.source')
outfile = File.expand_path('All-Commands.md')

input = IO.read(infile)

input = "## Global Options" + input.split(/## Global Options/)[-1]

input.gsub!(/\{[#:].*?\}/, '')
input.gsub!(/^(`[^\n]*?`.*?)\n: (.*?$)/, "\\1 -- \\2")
input.gsub!(/^: /, '- ')
input.gsub!(/\n- \*Default Value:\* (.*?)$/, ' (default: \1)')
input.gsub!(/- \*Must Match.*?\n/, '')
input.gsub!(/ \(default `None`\)/,'')
input.gsub!(/ \(\*or\* (.*?)\)/, '/\1')
input.gsub!(/^### ([\w\/]+)( +(.*))?$/, "## \\1\n\n> doing \\1 \\3")
input.gsub!(/> doing (\w+)\/(\w+)(.*?)$/, "> doing \\1\\3\n>\n> doing \\2\\3")
input.gsub!(/^\*\*(.*?)\*\*/, '_\1_')
input.gsub!(/##### Options/, '**Options:**')
input.gsub!(/^`-/, '- `-')
input.gsub!(/(?mi)(> [\s\S]*?)\n(_[\s\S]*?)(?=\n\*\*Options|\n#)/, "\\2\n\\1\n")
# input.gsub!(/^##/, '#')
input.gsub!(/(?<=\S)\n    /, "\n\n    ")
input.gsub!(/(?<=\S)\n+          /, ' ')
File.open(outfile, 'w') { |f| f.puts input }
# puts input
