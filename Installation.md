The current version of `doing` is <!--VER-->1.0.93<!--END VER-->.

    $ [sudo] gem install doing

Only use `sudo` if your environment requires it. If you're using the system Ruby on a Mac, for example, it will likely be necessary. If `gem install doing` fails, then run `sudo gem install doing` and provide your administrator password.

Run `doing config` to open your `~/.doingrc` file in the editor defined in the `$EDITOR` environment variable. Set up your `doing_file` right away (where you want entries to be stored), and cover the rest after you've read the docs.

> If you don't have an `$EDITOR` defined, you'll get an error running `doing config`:
>
>       error: No EDITOR variable defined in environment
>
> All doing commands that open an editor depend on this variable, so you need to set one in your shell's configuration/startup files. For example, for Bash you would add a line in `~/.bash_profile`:
>
>       export EDITOR="vim"


You can update doing to the latest version at any time by running `doing update` (which is a shortcut for `gem install doing` that will run with sudo only if absolutely necessary in your environment)

See the [[Troubleshooting]] section below for troubleshooting details.


