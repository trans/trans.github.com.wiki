# Ruby Heart High-Order Functions

Ruby Facets has a class called [Functor](http://rubyworks.github.com/rubyfaux/?doc=http://rubyworks.github.com/facets/docs/facets-2.9.3/core.json#api-class-Functor). In common computer science parlance, "functor" simply an objectified function. Ruby already has more than it's share of these with Method, Proc and block objects. So what's does the Functor bring to the table? It is a little more that just a first-class function, rather it is a <i>higher-order function</i>. What it allows us to do is define a function that responds dynamically to a message call. Here is very basic example to clarify the idea.

```ruby
    require 'facets/functor'

    f = Functor.new do |op, a|
      a.__send__(op, a)
    end

    f + 3   #=> 6
    f * 3   #=> 9
    f ** 3  #=> 27
```

So how are higher-order functions useful? There are many possibilities. Consider this crazy little core extension that just occurred to me this evening.

```ruby
    require 'facets/functor'

    class String
      def in_case(meth)
        Functor.new do |op, a|
          if op == :=== 
            a.__send__(meth, self)
          else
            nil
          end
        end
      end
    end

    case 'foo'
    when 'f'.in_case(:start_with?)
      puts "Hey it starts with an `f`!"
    end
```

And that's just off the top of my head. There are many potential uses. In fact, Ruby has a quite popular functor alreadly apart of the language called `Enumerator`. But that is a very specialize implementation. What the Functor does is make it easy to create your own small higher-order functions.

Now you can read plenty of interesting articles about the merits of high-order functions. I'll even provide you a few links (see below). But what I really want to talk about in this article is the merits of Ruby making higher-order functions an integral part of the core language. Even as the implementation stands, I think it's a good thing to add to the language. But, there is a downside to the this implementation of a Functor. It must create a new object instance every time it is used. Using a cache can help, but that raises issues of storage and serialization.

If, on the other hand, Ruby could internalize the concept of a Functor as a fluent method dispatch mechanism, Ruby would be able to remove this overhead. That is to say, if a higher-order function could be defined as a method, albeit a special kind of method, instead of as an object, then the overhead would be removed. Indulge my use of pseudo-code similar to error rescue notation to provide an idea of what our previous example could look like in script:

```ruby
    class String
      def in_case(meth) => op, a
        if op == :=== 
          a.__send__(meth, self)
        else
          nil
        end
      end
    end
```

Of course, the exact notation is not important. The point is that it's just a special kind of method that Ruby attaches to the class or module, and handles the dispatching mechanics internally without the need for instantiating a new "hollow" Functor object each time.

I think this would be a very cool feature. One of those things that would set Ruby even further apart from other languages.

**UPDATE**: Turns out that Python handles higher-order functions in a pretty cool way:

```python
    def f(n):
        def g(x):
            return x + n
        return g
```

Ruby doesn't have first-class methods, so emulating Python's behavior would require a slightly different approach, probably something like:

```ruby
    def f(n)
      g = lambda do |x|
        return x + n
      end
      dispatch g
    end
```

Where `dispatch` would be a new keyword akin to `return`. But this still suffers from the creation of an spurious object, albeit in this case it is a temporary local variable that probably can be GC'd. So this is a middle ground possibility. But I think the before mentioned tightly integrated idea is better. And we want Ruby to better than Python, right? ;)

Links:

* http://c2.com/cgi/wiki?HigherOrderFunction
* http://kbullock.ringworld.org/2007/03/26/higher-order-messaging/

---
categories: [functor, higher-order functions]