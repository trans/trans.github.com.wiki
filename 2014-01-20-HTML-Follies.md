HTML Follies

**DRAFT**

Despite all its glories, HTML also has some serious follies. I've never thought highly of the W3C in general. They seem to be on a never ending quest to build standards at a snails pace, yet end up with a result that is barely an improvement over previous solutions --if not actually worse. And unfortunately it is too often at an intolerable level of new complexity. For some reason K.I.S.S. seems to have been left off their principles sheet. For some clear examples, consider [XMLST] and [XML-fo]. I think [Web Components] are the latest ranking member.

So let's go through some of the glaring issues with HTML, what would be an appropriate solution and perhaps make some suggestion for how to mitigate the issue while still under the yolk of current standards.

## Headers Ought to be Titles

Presently HTML authors must handle the titling of sections as follows:

    <section>
      <h2>New Chapter</h2>
      <p>...</p>
    </section>

We assume here that the author was at least wise enough to put the header in the section and not above it. But why `h2` (which is a common choice)? Why not `h1` or `h3`? Well, there is no real reason. The document creator simply choose `h2` b/c it was in a range of the size of header he setup in the CSS. Therein lies a clear failure of design. The element is not being selected semantically.

The proper design would be:

    <section>
      <title>New Chapter</title>
      <p>...</p>
    </section>

Alas, HTML has no `title` element (outside of the header). We could argue for a numberless `h` instead --it amounts to essentially the same thing, but the term `title` is much more telling. Likewise `subtitle` is much more telling than any `h2` or `h3`.

Are best course of action, if we can have a title tag (maybe `t` for short?) is to always use `h1`. Use `h2` for subtitles. Headers of 3-6 should rarely, if ever, of use.


