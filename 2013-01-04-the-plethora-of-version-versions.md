# The Plethora of Version Versions

A couple of my programs have need of a Version API --a library for handling version numbers, and handling them well. Not only do they need a class modeling a *version number*, but also a *version constraint* and in one case even a *version conflict resolver* for requirements. Presently each project had its own code for handling versions. But as these projects have evolved it has became increasingly clear that effort was being wasted and that I should pull the separate bits of code together into a single gem on which they all could depend.

So I created the new project --actually it was some time ago, but I ran into that not-so-unusual snag, what to name it. Unfortunately there was already a `version` gem, and could think of no better name. So I put the whole thing on the back burner for some months. Today I finally returned to the question. I still don't have an answer, but to be thorough I searched of RubyGems.org using "vers". I thought there were a lot of ANSI code gems!

* [app-version-git](https://github.com/Ataxo/app-version-git)
* [Aversion](https://github.com/westarete/aversion)
* [GemVersion](https://github.com/jeffp/gem_version)
* [PerVersion](https://github.com/Bodacious/per-version)
* [rake-version](https://github.com/AlphaHydrae/rake-version)
* [Ruby Version](https://github.com/martinkozak/ruby-version)
* [SemVersion](https://github.com/canton7/sem_version)
* [version](https://github.com/stouset/version)
* [version_bumper](https://github.com/jondot/version_bumper)
* [version_string](https://github.com/djsun/version_string)
* [Versionary](https://github.com/RiverGlide/Versionary)
* [Versionator](https://github.com/charlotte-ruby/versionator)
* [VersionCheck](http://rubyforge.org/projects/versioncheck)
* [versioner](https://github.com/chaione/versioner)
* [Versionifier](https://github.com/xaviervia/versionifier)
* [VersionInfo](https://github.com/jcangas/version_info)
* [Versionize](http://rubygems.org/gems/versionize)
* [Versionr](https://github.com/thomasbiddle/versionr)
* [VersionSorter](https://github.com/defunkt/version_sorter)
* [Versionub](https://github.com/meh/versionub)

The majority of these gems address the same functionality, that of bumping a version number. If those some provide rake tasks, other just the API, and a few go a step further handling commits and gem pushes at the same time. One a few actually focus on modeling a *version number*, though all have some sort of internal model no matter how simplistic. Only one appears to provide a model any more sophisticated than simepl comparison and accessing named components (major, minor, patch, etc.) -- SemVersion also has simple constraint testing. 

It's too bad there is not more cooperation among gem developers. I think is an area in which the Perl community really has outshown others. Surely, in no small part to [CPAN](http://cpan.org) and the custom of naming libraries functionally, rather then creatively. 



----
Note [Versionable](https://github.com/phs/versionable) is something different, and pretty neat.
