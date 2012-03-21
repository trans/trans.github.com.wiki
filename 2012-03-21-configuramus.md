# Configuramus

The history of how to handle project configuration files has not been a particularly kind one to Ruby, and I can only imagine the same is true for other languages.

## The Conventions

### 1. Dot File

Probably the oldest convention around is the dot-file. A dot-file is, as the name implies, a file with a dot (`.`) in from of the name. Using traditional Unix shells files that begin with a dot are "hidden" files. All this means is they do not show up in the typical directory listing. So do files became the common means of adding configuration on a per-user bases by adding a dot-file to the users home directory where it could be easily found, yet hidden under normal circumstance (of course the reality is not so nice). Consequently project tool have adopted the same idea for project configuration, evidenced most clearly by SCM tools like Subversion (`.svn`), Git (`.git`) and Mercurial (`hg`). (Let us take a moment to acknowledge a brave anomaly to this pattern by the Darcs project which uses a `_darcs` directory instead).

The advantages of the dot-file lies mostly in the fact that it's a well worn standard and that it helps somewhat with directory clutter by keeping these files hidden under a typical listing. However, for the same reasons, they are a disadvantage, because many forms of file listing do not actually hide these files, for example a GitHub listing, nor is always advantageous that they be hidden because an important configuration file could be accidentally go overlooked. Also, dot-files are often without a proper file extension. Will personally I wish file systems supported a type field in the file node struct, so file extensions would not be necessary, the fact remains that file extensions are the primary way the file types are identified.

### 2. Crapfile

The so called "Crapfile" convention is another pattern that has been around for a long time in the form of the rather ubiquitous `Makefile`. Almost all C/C++ projects use the make tool to handle compiling. In Ruby, this same convention came into vogue by way of the Rake tool, a Ruby emulation of the make tool. Over the years this convention has become increasing popular. The popular Bundler project brought us the `Gemfile`. Heorku introduced the Procfile. And now a proverbial explosion of such files seems to be on the doorsteps of Ruby and Rails projects: 

The advantage of the Crapfile is that is visible and even prominent thanks to it's initial capitalization. In this sense it is the exact opposite of the dot-file. It's disadvantage is that too many of them tends to clutter up a project directory. This issue could be largely resolved if file listings grouped such files together instead of sorting them in with all-caps files, but as of yet no file listing provides for it. The bigger disadvantage is the lack of a file extension. As with dot-files, this leaves many tools such as file editors, unable to handle the file optimally.

### 3. Task Directory w/ Special Extension

A third type of common configuration file you will find in Ruby projects is the `task/<foo>.<tool>` or `tasks/<foo>.<tool>` file. These files came about as a means to split Rakefiles up into topical and shareable units, and indeed this pattern is predominantly used by Rake files, e.g. `task/test.rake`. But sometimes you will see the pattern used for other tools such a `task/test.watchr` file.

The use of `task` or `tasks` directory as a conventional location for project configuration files is, for most project tools, the most advantageous. It is clear where to find them, the `task` directory itself is not hidden and does not clutter up a project's root directory. The issue of the file extension yet again effect these files due to the use the tool name as the extension. Outside of the extension issue, there might be a slight downside if the project tool uses the configuration file as a project root marker, like the Rake project. While not a show-stopper --after all it can look for `task/*.<tool>`, it is not quite as ideal for the purpose.

### 4. Ordinary File

The last convention really isn't a convention at all. Some project just designate an ordinary file name as the configuration file and expect to find in the project's root directory. A good example of this is `cucumber.yml`. In may ways this is probably the best choice. It doesn't suffer from the file extension issue and the files generally sort separate from documentation files which are capitalized. However, it does suffer a bit in that these files don't stand out in any way as configuration files. And this fact allows then to still make a project seem cluttered if there are more than just a couple of these files.

## When to Use Which

Hidden dot-files have their place, but they are best reserved for files that the developer will rarely if ever edit by hand. Generated files are the best example of this. The simple reason for this rule of thumb? If a developer can't see a file, a developer won't know he may need to edit a file.

Crapfiles are not a horrible choice, though they do tend to clutter up project's root directory if too may are used. Better sorting by file listings would help this, but not completely nullify it.

Task files are probably the best approach overall, and are especially suited to tools that can have multiple configurations or configuration profiles. But even if a project does not support multiple configurations, using a single ordinary file in the task directory will help keep project directories nice and neat.

Ordinary files, while seemingly the least problematic, also have nothing that makes them special, which probably accounts for why they are so rarely used. On one hand their is motivation to say, "forget all the rest, use ordinary files". And yet on the very opposite hand there is a motivation toward saying, "just forget about using ordinary files at all".


## Is there a Better Way?

So, is there a better way? That depends on how you look at it. One thing is for certain, there is no *perfect* way, but that doesn't exclude the possibility of compelling approach that mitigates most issues.

One of the disadvantages of all of these approaches is that they make it difficult to share common configuration. That's not always possible, of course, as some tools use YAML or plain text configuration files. But many tools use Ruby script for configuration, and in those case it would be possible.

And obviously the overarching problem here is simply the fact that so many conventions exist. With such a variety of naming conventions, it exacerbates the issue of cluttered project directories multiple times over.

In an effort to create a comprehensive solution, the [Confection](http://github.com/rubyworks/confection) project has been created. Confection designate a single file, `Confile.rb`, in which all tool configurations can be defined. A typical entry in this file is for test configuration, for example to configure the `qed` test tool we might designate:

```ruby
  profile :coverage do
    config :qed do
      require 'simplecov'
      SimpleCov.start do
        coverage_dir 'log/coverage'
      end
    end
  end
```
