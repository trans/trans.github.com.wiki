I've been thinking a great deal about modern programming languages over the last year or so. I had decided it was about time for me to move on from Ruby and discover new ways. Ruby had been getting me down for too long. Not only was the community too rarefied, but the language has begun to feel stagnate. And I was tired simply tired of slow performance. True, Ruby has gotten faster over the years, but not nearly enough to compete. 

So what appear to be my options. After studying them for a while and I have been able to narrow the field with some fairly basic contrast, that you, dear reader, might take interest.

## Rust, Not Go

Go is a very tempting language for its shear simplicity. It doesn't take long to become fairly productive (although interfaces and channels take a bit longer). Go has a lot of big names behind it and Google has a lot of money to throw at the project. Yet despite it all, Go's simplicity comes with a some steep downside. Some things just aren't very convenient to code. Error handling, for example, isn't very pretty. The lack of generics is the other big show stopper. Plan for a windfall of copy and pasting to cover the same functionality for nothing more than type distinctions. Really, the only reason to consider Go is if Google decides to put it on equal footing with Java on the Android platform. Then, for merely pragmatic reasons, Go will be a choice one has take seriously.

The alternative to Go is Rust. Rust is truly a systems programming language. In the future, operating systems will be written in Rust. Not so for Go. With Rust one can reach just about as far down to bones of system as with C.

## Julia, Not R

The future of scientific programming likely belongs to Julia. Not only is it great for scientific programming, but like Python, and unlike R and MathLab, it is also a good general purpose programming language. Julia is fast -- about half as fast as C. ... In fact the only downside with the language is the Module system, which is barely more than an include system.

## Elixir, Not Haskell

I want to like Haskell. I get the beauty of the theory (although my grasp of the theory is admittedly weaker than I would like). But in practice I just can't do it. I quickly get bogged down in the clutter of all the types required to deal with various subtitles (just look up "random number generation in Haskell" and you'll understand).

The better alternative is Elixir. Elixir is a brethren of Erlang, and like Erlang, it is a very pragmatic functional language built on top of a rock solid virtual machine language (BEAM VM). It is also naturally
concurrent, as the actor model is built in to its design. So while it may not be the fastest language around in terms of raw speed, it often makes up for it by automatically taking advantage of multiple processors. (I was blown away when an Elixir version of a program I wrote was 6x faster than the Go version.) As with Haskell, Elixir is a functional language, which means proficiency will take some time. Even then expect to take a little longer to work out problems in a functional way.

## Clojure, Not Scala

First let me say that I am not against Scala. Indeed I would otherwise say, "Scala, not Java". And if you are coming from Java and don't have any desire to jump from the object-oriented camp to the functional camp, then Scala is ticket. But, if you are interested in making that jump than Clojure is the choice de jure.

Clojure is remarkable on a number of counts. Its is purely functional, all data structures are immutable, it targets the JVM, but it can also target the CLR and JavaScript, and if you are already familiar with Lisp it's an easy transition.

