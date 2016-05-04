# Gin vs Phoenix

I am currently evaluating web frameworks to decide what to use for a new project.
Despite my fluency in Ruby, I have decide against using Rails or any other Ruby-based
solution. The project, if successful, will handle heavy loads. And from what I have
frequently read, Rails project require significant gymnastics or conversions, at least
in part, to other languages, to handle it. I would look to preempt such eventualities.

After considerable consideration, I have narrowed my choices down to [Gin]() which is 
a [Go]-based solution, and [Phoenix]() which is an [Elixir]-based one.

The first things first, I need to create a "Hello World" application for both frameworks.

### Drinking Gin for the First Time

Gin was the easiest to setup, which makes sense since it minimalist framework. Installation
is basically three steps.

    $ sudo apt-get install golang
    $ export GOPATH="$HOME/.local/lib/golang"
    $ go get github.com/gin-gonic/gin

Note on step two, I actually did a bit more by adding the following to my `~/.profile` script.

    export GOPATH="$HOME/.local/lib/golang"
    export PATH="$PATH:${GOPATH//://bin:}/bin"

No doubt in the future, I will need to install other dependencies, e.g. [Polymer]. And though
it will require some additional steps on my part, it does feel kind of nice to have complete
freedom in deciding what these other components will be.

Speaking of which, I decided to use [Goat]() to manage my project so I don't have to use golang's traditional
global workspace (a design decision that boggles my mind actually).

    $ go get github.com/openbohemians/goat

Then I create a project directory.

    $ mkdir mygin
    $ cd testgin
    
And add a `.go.yaml` file to my project.

    ---
    path: github.com/trans/wow
    deps:
        - loc: github.com/gin-gonic/gin

Now I just need to create a little go script. The example given on the Gin website is amusingly
a JSON-based "Ping-Pong" example -- a fun deviation from the usual Hello World. I'll take it.
And I create a file called `test.go` as follows:

    package main

    import "github.com/gin-gonic/gin"

    func main() {
        r := gin.Default()
        r.GET("/ping", func(c *gin.Context) {
            c.JSON(200, gin.H{
                "message": "pong",
            })
        })
        r.Run() // listen and server on 0.0.0.0:8080
    }

Then I compile the project.

    $ goat build 

An executable file called `mygin` appears and I simply run it.

    $ ./mygin

## Ignition with Phoenix

Phoenix, unlike Gin, is a full-stack framework, and it shows. While it wasn't much more
difficult to install and get a test project up and running, the number of dependencies
is rather eye-popping. It starts with Erlang, which sits behind Elixir. And then Elixir
which sits behind Phoenix. And then all the Elixir modules Phoenix needs that it pulls
down from the Hex.pm package manager. And on top of all that it uses (albeit optional
if you really want) [brunch.io]() which needs [node.js] with [npm] and a slew of
npm modules too. All said, I'd estimate well over 100 new packages were installed.

