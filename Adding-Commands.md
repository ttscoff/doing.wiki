You can add your own commands to Doing by placing ruby files in `~/.config/doing/commands`. You can change the location of this folder by adding a path to your config file:

```yaml
---
plugins:
  command_path: ~/my/path
```

Doing uses [GLI](https://github.com/davetron5000/gli/wiki/Reference) to add subcommands. The WWID object is available in the global options, the first argument passed to a command block.

You can find [some example commands](https://github.com/ttscoff/doing/tree/master/lib/examples/commands) in the Doing repo. These mostly show how to use existing commands and apply pre-determined flags and options to create more natural language commands (shortcuts, kind of).

An example command:

```ruby
desc "Test Stuff"
long_desc "This command is coming from #{__FILE__}"
command [:test] do |c|
  c.action do |global, options, args|
    path = Doing.config.settings.dig('plugins', 'command_path')
    Doing.logger.info('Test:', "Command from #{path}")

    puts global[:wwid].views.join("\t")
  end
end
```

Put a command like this in your command directory, and when you run `doing help`, you should see your command listed.

```console
$ doing help test

NAME
    test - Test Stuff

SYNOPSIS

    doing [global options] test



DESCRIPTION
    This command is coming from ~/.config/doing/commands/test.rb
```

If you want to create a command that serves as a shortcut for an existing command but with preset command line options, duplicate the command from the source code (in `bin/doing`) and manually set the options keys. Then you can call the original command with those options:

```ruby
cmd = commands[:view]
action = cmd.send(:get_action, nil)
return action.call(global_options, options, args)
```

A more detailed example can be [seen in the wiki command example](https://github.com/ttscoff/doing/blob/master/lib/examples/commands/wiki.rb).
