# On the Meaninglessness of Class vs Module

**DRAFT**

In the spirit of the Halloween season, lets take a fun example, the Warewolf. Let us say we already have classes for Man and Wolf at our dispossal --some smart programmer already did the hard work for use and developed definitive representations:

    class Man
      def stand_upright
      end
    end

    class Wolf
      def howl
      end
    end

Now what about a Warewolf? Half-man and half-wolf, what superclass do we use in its case? Most classes have clear superclass, but some, such as our warewolf, it is not so clear cut. Perhaps we decide that a warewolf in our universe is more like a wolf then a man, so:

    class Warewolf < Wolf
    end

But we are still left to add Man's qualites to our Warewolf. Ruby gives us no way to do this given our original classes, requiring us to refactor the former classes into modules, something like:

    module ManLike
      def stand_upright
      end
    end

    module WolfLike
      def howl
      end
    end

    class Man
      include ManLike
    end

    class Wolf
      include WolfLike
    end

    class Warewolf < Wolf
      include ManLike
    end

That might seem all fine and dandy, albeit very long-winded, but in a real world scenario the original classes are not necessarily under our control, leading us to the only, and unenviable, option of re-implementation.

But perhaps we change out mind and decide our warewolves are more human than wolf.

But wait it's a bit worse than that. We thought by using Wolf as the superclass we were saying a warewolf is more a worl than a man. But we would be wrong.

The difference lies in the order of method inheritance chain. If two method conflicts, guess which one takes precedence? Would you be suprised to know that is not the superclass, but the rather the mixin?

This severely limits the utility of Ruby inheritance model and contributes in no small part as to why we see so little *semantic* subclassing in Ruby programs (as opposed to the simplistic base-class designs we frequently see).

...

But it is arbitrary. Consider this little Halloween trick:

  class Module
    def self.new(*a,&b)
      c = Class.new
      c.include self
      c.new(*a,&b)
    end
  end

The distinction between a module and a class it Ruby is purely a superficial one that has been hard coded into the language for no utilitarian reason. It is there only as an artifact of the original conceptualization.

Removing the distinction of class vs module has nothing to do with multiple inheritance. Classes still only have a single superclass. Rather it is the principle of ... that is being violated. There is no need for a module to know it's a module or class it know it's a class. Both are merely OOP-type encapsulations. What matters is how they are used.

There is also a wonderful side benefit from this removal. Load order would no longer matter when two different scripts attempt to utilize the same namespace. 
