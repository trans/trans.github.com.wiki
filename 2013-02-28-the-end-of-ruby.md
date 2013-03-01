# The End of Ruby

I have given 10 years of my life to Ruby. And in return I have been ridiculed, mocked, laughed at, shunned, harassed, ignored and all but excommunicated from the community. And all for nothing more than trying to be a constructive part of it. 

...

The first thing Ryan Davis ever said about me was a [slander](http://blade.nagaokaut.ac.jp/cgi-bin/scat.rb/ruby/ruby-talk/215440]) of my first two Ruby projects.

> No, I never looked at reap. I wouldn't touch it or facets with someone else's ten foot pole.

Sound like an objective point of view? He hadn't even looked at the project but he knew he wouldn't touch it. Why? I had no idea, but I would later come to understand that it actually had nothing to do with code. Reap and Facets were the first two open-source projects I had ever attempted to maintain in my life, and at that time they hadn't been out long. Both were early in their 0.x series of release. So I accepted the criticism, despite its nonconstructive form and worked to make my projects better. And though with time the quality and quantity of project continued to improve, the way I was treated did not.

...

I submitted a patch to RubyGems once to allow a list of resource links in the gemspec, e.g. `home`, `docs`, `issues`, etc. Ryan did nothing but tear it apart, again offering little in the way of constructive advice, but spilling slurs and curse words throughout his line by line "critique". When I responded --in order to have a *dialog* about why I coded things the way I did, he only became more vitriolic. A comment he posted, containing a dialogue he had with a colleague of his (more about this person below), in some ill attempt to justify his behaviour:

    5:13:17 PM Professor: he tried to defend every single one
    5:13:26 PM Professor: none of them he went "ok, thats fine, i'll do it that way"
    5:13:28 PM zenspider: he needs to learn how the fuck to take critiques

It would seem he and his company think dialog is nothing more than a questioning of their authority.
Perhaps it would seem ironic then that once again I did accept every (actual) critique, whether I agreed with it or not (I had no avenue for discussing it), and made a [new patch](https://github.com/rubygems/rubygems/pull/15) addressing every point. And though I specifically asked that anyone but Ryan Davis review it, I and the patch were ignored. Months later the request was closed with only a small comment from Ryan Davis, "Looks like this is dead." To this day the gemspec does not support links, and one must still enter them by hand on rubygems.org.

...

The last straw..

Sometime ago I improved the design of FileUtils a good bit and [submitted a patch](https://bugs.ruby-lang.org/issues/4970) to ruby-core. I did so because Ruby Facets adds a couple of extensions to FileUtils, and they way the code had been written made it very cumbersome to do so properly. The patch was review and accepted.

Last week Eric Hodel found an subtle bug in the code --none of the tests caught it. The problem was easy enough to ascertain and to fix. I actually offered an idea for a solution that would actually make the code even better. Again there was no dialog. I was ignored. Eric sanctimoniously appointed himself maintainer for fileutils.rb and decided to revert all the improvements back to the old code. Despite the fact that the new code already went out with Ruby 2.0 preview release (so much for "feature freezes"). Despite the fact the the new code is far superior to the old ([compare for yourself](http://bugs.ruby-lang.org/projects/ruby-trunk/repository/revisions/39544/diff/lib/fileutils.rb)). And despite my objections. There is only one reason Eric reverted that code. To spite me. 

He would deny it, of course. But the evidence is clear enough. Why no dialog? Why such a drastic reversion of clearly improved code that passes all tests? Why was Aaron the only other person to comment with out any construct comment, just a "yea do it". Taken in conjunction with the combined the history of this groups persecution of me, the answer is clear.

When a project begins reverting released code solely on the basis of personal vindictiveness, that project is on a fast track to doom. Ruby has become such a project. I am not the [first to see it](http://news.cnet.com/8301-13846_3-9838477-62.html), or the first to [react to it](http://www.rubyinside.com/why-the-lucky-stiff-is-missing-2278.html), and comments about it are only increasing.

* http://www.jperla.com/blog/post/ruby-is-a-ghetto
* http://gilesbowkett.blogspot.com/2013/02/nodejs-hatred-reveals-significant.html

That main clique now running the roost are arrogant ingrates, rude and vindictive. Utterly lacking in professionalism. I have no doubt many people will want to disagree --of course most people have not had enough interaction with these individuals to really know them. But enough people have seen it and have remarked on it.






