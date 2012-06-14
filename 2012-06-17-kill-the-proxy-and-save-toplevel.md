# Kill the Proxy and Save Toplevel

One of the more curious aspects of Ruby is the "Toplevel" object, otherwise known a `main`.

```bash
  $ pry
  [1] pry(main)> self
  => main
```

This `main` is rather odd entity in that it is special object with special functionality that delegate to the Object class. For example, using `def` at the toplevel actually defines new private method on the Object class.

```ruby
  > def hello_world
  >   "Hello Wolrd"
  > end
  > Object.private_instance_methods(false)
  => [:DelegateClass, :hello_world]
```

Did you have any idea that the Toplevel was so powerful as to pervade every object in the system? Well, usually it doesn't present an issue since NO ONE IN THEIR RIGHT MIND EVER DEFINES A METHOD AT THE TOP LEVEL, at least not in production applications.

Unfortunately it has some other negative side effects as well. For instance one can't as easily create a DSL-based scripting language out of Ruby b/c the DSL methods will end up in very object, which can cause unexpected consequences. One can work around this by using Toplevel singleton methods instead, but then you have to make sure you user know this too, and alway prefix their methods with `self.`. Another issue is that the Toplevel isn't even a full proxy for Object. For instance, try defining a dynamically named method at the Toplevel using `define_method`.

```ruby
  > define_method(:hello_world) do
  >  "Hello World"
  > end
  NoMethodError: undefined method `define_method' for main:Object
```

For a very long time I have advocated that both of the these issue be banished by changing Toplevel into it's a self extended module instead of the current half-baked Object class delegator.

```ruby
  > module Toplevel
  >   extend self
  > end
```

When a Ruby script is executed it would be executed from within this Toplevel namespace. With it, all expected functionality is available to us, such as `def`, as well as the module methods that we would likewise except, such as `define_method`. Methods defined in the Toplevel would no longer invade every object, leaving us free to use Toplevel as serves our application best.

Some neat side effects of this approach include the ability to include Toplevel in class definitions if it suits our usecase, as well as calling on methods defined on Toplevel.

```ruby
  class Cool
    def hello_world
      if Toplevel.method_defined?(hello_world)
        Toplevel.hello_world
      else
        "Not so worldy, hello."
      end
    end
  end
```

But by far my favourite use of such a design is the ability to use Toplevel for Ruby-based DSL scripting. For a familiar example consider Rake. Rake has a Rake::DSL module which is included in a special execution context where rake files are evaluated via special loading code. But with Toplevel, it would be possible to mix Rake::DSL directly into it and then rake files could be loaded with a simple `require`.
