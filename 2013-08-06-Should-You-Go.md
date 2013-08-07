# Should You Go?

**2012-080-06 [DRAFT]**


I've been working on a (somewhat esoteric) IME for Android over that last couple of years and recently I decided to automate part of my design process. I had been manually evaluating keyboard layouts for ergonomic quality. But having put so much time and energy into evaluating one layout after another, trying to ascertain which is optimal in my mind, and never coming to a firm conclusion, I decided something had to give. And so I did what a coder does best: I wrote a program to figure it out for me. The idea was straight forward. I would code the principles by which an ergonomic layout is to be judged, assign a score to each of those principles, and then have the computer shuffle through every permutation to find the one with the highest score.

Thanks to its elegance and my high fluency in Ruby, I was able to whip-out an initial working program in a few hours, and by the end of the day I was getting useful results. Unfortunately there was a problem. It was Way Too Slow. The first thing that become clear was that a brute force search wasn't going to cut it. There were simply too many possibilities. To remedy that I added a simple genetic algorithm and seeded it with an initial population of layouts I already knew to be at least pretty good. That helped a lot, but it was still Way Too Slow. So then I decide to turn this new problem into an opportunity. And that's where this story gets interesting...

I had been wanting to learn a new modern programming language for a while. Having a relatively small yet substantial problem to solve made for the perfect excuse. After doing some research on Go, Julia, Haskell, Erlang and Elixir --languages expected too offer a nice bump in speed (wait, isn't that just about any language compared to Ruby?) I narrowed my choices to Elixir and Go. I choose Elixir because it was a *functional language* but borrowed much of it's syntax from Ruby, which should make the transition easier. And I choose Go because it was a lower-level language, potentially offering the greatest speed gain. I've always hated C and I will never endeavor to be proficient in it. But Go presents a much more approachable way to program that is fairly close to writing C. So I am pretty tickled by its prospects. I dived into the Elixir first, but I will save my thoughts on Elixir for another post. The rest of this article will cover my thoughts on coding in Go.

If I were to sum things up as concisely as possible I would say this about Go: "The really good thing about Go is that there is so little to it. The really bad thing about Go is that there is so little to it." That is very accurate. In Go I had to write a routine to *concat arrays of string*. I stress "array of string", because, yes one would have to write a completely separate routine to *concat arrays of int*. 
Go has no general functions. Every function is type specific to its very bones. Many a question on the golang-nuts mailing list ends with the post "There is no general solution...". It really does seem crazy how many hoops one has to jump through to get everything done. What would be a clear one-liner in Ruby, well, it will take at least a handful of lines in Go. In the future, I truly expect to hear old-time Go coders swapping legends about maintaining a million lines code. (Hey hey. Just like those heady COBOL days!)

But!!! (*triple exclamation*) There is a silver lining. As awful as all that sounds, the downright *simplisticness* (can I get away with that term?) of Go does have two really great benefits. First, there isn't much to learn with respect to the language itself. It literally takes a day to learn all the basic constructs and to get up and running at a pretty good clip. Secondly, because every itty-bitty routine must be coded there is hardly any doubt as to exactly what the code is doing and there is plenty of room for optimization all along the way. Granted it leaves room for a poor coder to write less than optimal code too, but Go Trusts You. On the whole the extreme simplicity of the language is a plus.


If the Go designers ultimately find a way to support generic functions --and by all accounts they are at least [open to the prospect](http://golang.org/doc/faq#generics), the language would become much more accessible. Let me provide an example. Here it the code to concat two array of string.

    func concat(a, b []string) []string {
      ret := make([]string, len(a) + len(b))
      copy(ret, a)
      copy(ret[len(a):], b)
      return ret
    }

It can only be used for []string values. Nothing else. If I need to concat two int arrays, well then I need another function.

    func concat(a, b []int) []int {
      ret := make([]int, len(a) + len(b))
      copy(ret, a)
      copy(ret[len(a):], b)
      return ret
    }

There is no difference between these two function except the array's element type. Einstein had a saying, "Everything should be made as simple as possible, but not simpler". In this case, and a few other akin to it, Go made things *too* simple.

Beyond that coding in Go was fairly comfortable. The syntax is actually harder to read than it is write, as strange as that sounds. After writing in it just for a short while it starts to feel very natural, which probably accounts for why I was able to write my program in just over a day, despite never having written a lick of Go before. In particular I have to give props to Go's `for` loop construction. The whole `i, x := range myarray { ... }` thing makes writing most loops a breeze.


"The case-for-visibility rule is unlikely to change however; it's one of our favorite features of Go."

I have to give a push to Go on the documentation front. What is available is still quite weak. However, given how new the language is, the current state of documentation is actually rather commendable. With its growing popularity, clearly this is a situation that will improve rapidly.

On the downside, Go's standard project structure is lacking significantly. Essentially it pushes the *one giant workspace* approach to development (see http://golang.org/doc/code.html). That might make sense for a software development house, but for other types of coders that is really not acceptable. I sometimes have projects where the code is just an auxiliary aspect. The project could have presentations, spreadsheets, markup documents, etc. If there is code associated with the project it needs to reside along side these other documents and not be handicapped for doing so. Currently the only way I see for doing this is to adjust the $GOPATH every time I work on such a project. No fun. Hopefully there is a better way yet too be discovered, or that the Go designers will eventually provide.

In conclusion I highly recommend Go. Down the road I plan to compare Go to Rust, and at that time perhaps my opinion will change, but until then I think anyone still coding C when it isn't absolutely neccessry to do so, is just a glutton for punishment.


