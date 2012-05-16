# Configuration Rodeo

The history of configuration file conventions for Ruby projects has not been a particularly conclusive one. No one pervasive convention has ever developed. No developer has ever laid down a clear set of rules of engagement that we all can agree are worthy of follow. Rather, the realm of the developer in working out how to handle configuration for their project tools still smacks a bit of the Wild West. 

Nonetheless, although no one approach has superseded all others, there are handful of patterns that tend to be used. We will review these conventions and then consider a possible comprehensive solution that could move us past the chaos du jour. 

## The Conventions

### 1. Dot File

Probably the oldest convention around is the dot-file. A dot-file is, as the name implies, a file with a dot in front of its name. Using traditional Unix shells, files that begin with a dot are *hidden files*. For the most part all this means is they do not show up in the typical directory listing, although some file tools will also ignore dot-files by default.

Back in the day, these files became the conventional means of adding per-user configuration to a system by adding dot-files to a user's home directory. There it was easily associated to a user and accessible, yet hidden from normal view. Consequently, project tools have adopted the same idea for project configuration, evidenced most clearly by SCM tools like Subversion (`.svn`), Git (`.git`) and Mercurial (`.hg`). Many Ruby-based tools have followed suite, such as RDoc's `.document` and YARD's `.yardopts` and `.yardoc`.

The advantages of the dot-file lies mostly in the fact that it's a well worn standard, and that it helps somewhat with directory clutter by keeping these files hidden under a typical listing. However, for the same reasons they are also a disadvantage. Many types of file listings do not actually hide these files, for example a GitHub listing, nor is it always advantageous that they be hidden because an important configuration file could go accidentally overlooked. Also dot-files are often without a proper file extension. While file extensions feel archaic, the fact remains that file extensions are still the primary way that file types are identified.

### 2. Crapfile

The so called "Crapfile" convention is another pattern that has been around for a long time in the form of the rather ubiquitous `Makefile`. Almost all C/C++ projects use the Make tool to handle compiling. In Ruby, this same convention came into vogue by way of the Rake tool, a Ruby emulation of the Make tool. Over the years this convention has become increasing popular. The Bundler project brought us the `Gemfile`. Heroku introduced the `Procfile`. And now a proverbial explosion of such files seems to be on the doorsteps of Ruby and Rails projects. 

The advantage of the Crapfile is that it is visible and even prominent thanks to it's initial capitalization. In this sense it is the exact opposite of the dot-file. It's disadvantage is that too many of them tend to clutter up a project directory. This issue could be partially resolved at least if file listings grouped these files together instead of sorting them in with all-caps files, but as of yet no file listing provides for it. Another disadvantage is again the lack of a file extension. As with dot-files, this leaves many tools such as file editors, unable to handle the file optimally. However some tools do allow for an optional extension, e.g. `Rakefile.rb` is recognized by Rake, so there is some mitigation of the extension issue.

### 3. Task Directory w/ Special Extension

A third type of common configuration file you will find in Ruby projects is the `task/<foo>.<tool>` or `tasks/<foo>.<tool>` file. These files came about as a means of splitting Rakefiles up into topical and shareable units, and indeed this pattern is predominantly used by Rake files, e.g. `task/test.rake`. But sometimes you will see the pattern used for other tools such as a `task/test.watchr` file.

The use of `task` or `tasks` directory as a conventional location for project configuration files is can be advantageous for many project tools. It makes it clear where to find them, the `task` directory itself is not hidden and does not clutter up a project's root directory and the design dictates the flexibility of allows multiple, and thus topical, configuration files. However, the issue of the file extension yet again effects these files due to the use the tool name as the extension. Also, there might be a slight downside if a project tool uses the configuration file as a project root marker. This is what Rake does with the Rakefile. While not a show-stopper --after all it can look for `task/*.<tool>`, it is not quite as ideal for the purpose.

### 4. Config Directory

Rails came along an introduced a variety of conventions for Ruby-based web applications, but also with ramifications for Ruby project's in general. One of the conventions introduced is the use of a `config` directory to house configuration files relevant to the Rails project. Unlike files in the `task` directory, there is no special extension involved. Generally the whole name of the file is used to identify the purpose of the file. For example `config/database.yml` is used to configure access to the underlying database.

At first glance, using `config` seems to have all the advantages of the `task` directory without the any of downsides associated with using special extensions. However, the convention hasn't caught on for non-Rails projects. The reason is unknown to me, but perhaps it as trivial as the the simple fact that the term `config` is six-characters long, whereas all conventional project directory names, that have managed to persist, are five or less and most often only three or four characters. It might seem a silly thing to get caught up on, but when a developer is looking at project file listings dozens of times a day or more, the fact the one entry should stick out excessively from the rest is what is commonly called an "eye-sore". And an "eye-sore" is plenty of reason to deter usage. It is interesting to wonder if Rails had chosen a shorter term, say `conf/` or `cfg/` if it would have made the jump. In any case, that is mere speculation.

There are a few project's that support a `config` directory, and do so to good effect. Cucumber for example will look for either 'cucumber.yml', 'config/cucumber.yml' or '.config/cucumber.yml'.

### 5. Ordinary File

The last convention really isn't a convention at all. Some project tools just designate an ordinary file name as the configuration file and expect to find it in the project's root directory. In many ways, one could argue this is the best choice. It doesn't suffer from the file extension issue and the files generally sort separate from documentation files which are capitalized. However, it does suffer a bit in that these files don't stand out in any way as configuration files. And this fact allows them to still make a project seem cluttered if there are more than just a couple of them.

## When to Use Which

Hidden dot-files have their place, but they are best reserved for files that the developer will rarely if ever edit by hand. Generated files are the best example of this. The simple reason for this rule of thumb? If a developer doesn't see a file, the developer might not realize it exists and thus not know that he may need to edit the file.

Crapfiles are not a horrible choice, though they do tend to clutter up project's root directory if too may are used. Better sorting by file listings would help this, but not completely nullify it. Some developers argue against their used because the `-file` suffix is rather redundant. And they are right, but it does provide a distinguishing tell clearly designating that these files are configuration files.

Task files are a good approach overall, and are especially suited to tools that can have multiple configurations or configuration profiles. But even if a project does not support multiple configurations, using a single ordinary file in the task directory will help keep project directories nice and neat --essentially co-opting the advantages of the `config` directory without the long six-character name.

As for the `config` directory. If you are developing a Rails project, then that is were you would expect configuration files to go. And for Rails-only project tools that is the sensible choice. However, some have argued that `config` is just for Rails itself and should not be co-opted for project tool usage.

Ordinary files, while seemingly the least problematic, also have nothing that makes them special, which probably accounts for why they are so rarely used. On one hand, their is a motivation to say, "forget all the rest, use ordinary files". And yet on the very opposite hand, there is a motivation toward saying, "just forget about using ordinary files at all".


## Is there a Better Way?

So, is there a better way? That depends on how you look at it. One thing is for certain, there is no *perfect* way, but that doesn't exclude the possibility of compelling approach that mitigates most issues.

One of the disadvantages of all of these approaches is that they make it difficult to share common configuration. That's not always possible, of course, as some tools use YAML or plain text configuration files. But many tools use Ruby script for configuration, and in those case it would be possible.

The overarching problem here is simply the fact that so many conventions exist. With such a variety of naming conventions, it exacerbates the issue of cluttered project directories multiple times over.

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

Confection allows configurations to be groups into profiles. Tool developers can take advantage of profiles as suite the needs of the tool (or not at all).

Normally configurations are Ruby scripts, but Confection also allow plain text configurations (which can even be co-opted for YAML configuration if desired). For example, if YARD were to support Confection we might have:

```ruby
  config :yardopts, %{
    --title "My App"
    --private
    lib
    -
    [A-Z]*.*
  }
```

The major advantage of using a single configuration file is the ability for variant configurations to share
settings via local variables.

Another advantage is to import configurations from other projects. For example, the QED project
provides the basic SimpleCov configuration which can be easily reused.

```ruby
  profile :coverage do
    config :qed, :from=>qed, :from_profile=>:simplecov
  end
```

Confection is still very much a work in progress. The exact API is still being hammered out, even the definitive name for the `Confile` is still up for debate. The the overarching design is in place and numerous advantages over the scattered approaches of the past.

