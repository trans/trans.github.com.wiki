# Real Metal

One of the most regarded capabilities of Ruby, in contrast to many other programming languages, is its powerful meta-programming chops. While not every bit of the language is meta-programmable, the vast majority of it is.

But despite its prowess there is a serious weaknesses in its design: _The functions on which meta-coders must depend have no guarantee_. Consider the most basic reflection method of determining the class of an object, fundamental to almost any meta-programming. We can write a class that completely subverts the ability to determine an objects class.

```ruby
class Foo
  def class
    "I Confuse You!"
  end
end
```

Because `Foo` has overridden the `#class` method, there is no way to determine the class of an instance of Foo. And code dependent on the `#class` method "contract" is going to choke.

We can be thankful that most programs will, by simple happenstance, never tread on any of these important methods, and in the few cases where they might, most Ruby coders are aware enough to steer clear. Yet there are other cases not so easily handled. Consider Ruby's relatively new BasicObject class. It has the minimal number of methods necessary to function as an object in Ruby. This is excellent for the construction of open classes akin to OpenStruct, but consequently there is no way to find out what methods are defined on such an object because there is no such method as `#methods` or `#instance_methods`. Moreover, BasicObject is still not completely empty. It still defines `__id__`, `__send__`, `instance_eval` and `instance_exec` and a few others, without which an object simply wouldn't be usable.

So basically Ruby has settled on a "close enough" approach to handling reflection and meta-programming. This is understandable to some degree. OOPL principles might be used to argue that no method should standout side the realm of the inheritance chain, and thus all methods are necessarily subject to overrides.

But why should there be any risk in the first place?

I developed a small library to this end. It basically works as follows:

  $meta = Proc.new do |obj|
    Functor.new do |op, *a, &b|
      Kernel.instance_method(op).bind(obj).call(*a, &b)
    end
  end

  $meta["FOO"].class #=> String

This meta-function works fairly well in most cases. However it has two shortcomings that make it essentially impractical for production use: 1) It is terribly inefficient, and 2) It doesn't work for BasicObject instances, since BasicObject doesn't include Kernel, Kernel methods can't be bound to them.

Ideally, Ruby could provide a set of "meta-functions" that cannot be overridden in-class, and that use an alternate notation so as not to conflict with ordinary methods. These methods could all be defined in a special module but accessed via a special notation using `$` on regular objects:

```ruby
 obj = Object.new
 obj$class #=> String
```

Numerous other methods could be made available through this, in general all public Kernel methods are candidates for inclusion, though a few would come from Module and be just for classes and modules, such as `#instance_methods`.

The robustness this would bring to Ruby meta-programming should not be understated. When a single line of code can so easily cause every object in a program to fail, it's not unreasonable to seek some guarantees.

