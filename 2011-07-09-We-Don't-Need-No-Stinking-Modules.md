# We Don't Need No Stinking Modules

Among experienced developers you will hear no end of praise for delegation. All things considered, it is the most powerful, flexible and controllable means of incorporating reusable behaviors. Even so, I recollect that I once read, no object-oriented programming language utilized delegation as it's only means of handling modules.

With the talk of Ruby 2.0 support the concept of Module#mix (essentially a traits system), I can't help but wonder why bother. In fact, I have a bit of code for you to consider.

```ruby
def use(delegate)
  @_delegates << delegate
end

def method_missing(s,*a,&b)
  delegate = @_delegates.find{ |d| d.respond_to?(s) }
  if delegate
    delegate.send(s,*a,&b)
  else
    super(s,*a,&b)
  end
end
```

And here we have the basis of a delegate-based reusable component system. Of course, we need to work this at the class level too, if we want move past Prototype-based OOP. That's not difficult, we just use a class level delegate store, and override #new to insert the delegates on initialization.

Is there really anything else that we need? Okay, the caveats.

* It's not going to be very fast having to "find" the methods like this every time. Granted. But I suspect that an optimized version of this could be implemented in Ruby itself, mitigating most if not all of that.

* The delegate has no access to the object's state. This is a serious issue for mixins such as Enumerable. The could be fixed by giving the delegate access to the delegator. Since a delegate can be reused by other objects, this would require we duplicate each delegate as it is added to an object and pass it a reference to the delegator. That would be pretty inefficient though. Better would be a dynamic variable handled by the Ruby interpreter itself on the fly. 

