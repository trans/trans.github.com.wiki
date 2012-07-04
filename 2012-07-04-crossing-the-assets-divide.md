# Crossing the Assets Divide

Working on [Smeagol](http://github.com/rubyworks/smeagol), a read-only Gollum server and static site generator, I've come across an unusual issue. One of the feature Smeagol provides is the ability to view page history. By providing a git commit id or tag name in the URL, an older version of any page can be viewed. Now, if a page include a local asset, an image begin the typical example, the image file clearly must come from the same commit as well. And here is were a problem arises. While *content assets* can be versioned, *design assets* should not. In other words, we may want to look at the content of an old page for historical reference; we don't want look at it as if on the website as it was designed way back when. Indeed, the functionality of site may have had bugs in it, it may have a had a very stark layout, it might have any number of issues which have since been corrected. Certainly the site should not serve up old stylesheets, javascripts, background images and the like. Only old *content* must be served.

As it has become the fashion in web-design, stylesheets, javascripts, images, adn so on are placed in a single `assets/` directory. But as it turns out in this case, there turns out to be a need to divide the assets directory two. One directory for design and the other for content.

I now find myself with the unenviable decision of what to name these two directories. Do I keep `assets/` for design or content? And what do I name the other directory? Or should I use two new names altogether?

