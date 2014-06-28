You would think that any reasonable human being endeavoring to invent a light-weight markup format would look at `_foo_` and naturally conclude without a second thought, that if it were to do anything at all it would render as an underlined <u>foo</u>. But apparently, if you happen to be John Gruber and the creator of the most popular markup format in use today, Markdown, that cold case of obviousness is somehow completely wrong. Gruber instead decided it should do the exact same italic emphases as `*foo*`. 

    Sad little _foo_. How sad for you.
    To be underlined is your sole pursue.
    But regulated to lean, like an Italian Pisa
    it would seem, never to truly be
    a truly proper underling. Oh, the irony.

By the way, Redcarpet, Github's markdown parser, does support an `:underline` configuration option. It sure would be _nice_ if they _turned it on_! And if others followed suite.
