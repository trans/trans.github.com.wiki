You would think after all this time Ruby's Exception class would be a rather robust and clearly comprehensible class.

```ruby
  raise(exception [, string [, array]])
```

Now lets try something 

```ruby
class MyError < Exception
  def initialize()
    super()
  end
end
```

```ruby
>> raise MyError
MyError: MyError
	from (irb):12
	from /home/trans/.rbenv/versions/1.9.3-rc1/bin/irb:12:in `<main>'
```

No problem. But now lets try to set the message and the backtrace.

```ruby
>> raise MyError, "This is an error!"
ArgumentError: wrong number of arguments (1 for 0)
	from (irb):8:in `initialize'
	from (irb):13:in `exception'
	from (irb):13:in `raise'
```

Clearly Ruby expects any Exception's initialize method to handle the message argument. That's a rather strict contract for something Ruby is letting us override. But okay, let's take that as a given. Obviously Ruby is routing the #raise call to the exception's initializer. So then we should that the third `array` argument would passed along too. Turns out that's not the case.

```ruby
class MyError < Exception
  def initialize(*args)
    p args
    super(*args)
  end
end
```

```ruby
>> raise MyError, "This is an error!", caller
["This is an error!"]
RuntimeError: This is an Error!
	from (irb):1
	from /home/trans/.rbenv/versions/1.9.3-rc1/bin/irb:12:in `<main>'
```

Nope. No caller in sight. So where did it go? Turns out Ruby is setting the caller via the error's `#set_backtrace` method and doesn't depend on the initializer to handle it at all. This seems rather odd, since it was keen on letting the initializer handle the message argument, and would blow-up if the class won't take it.

So the upshot is that we can't customize an exceptions initializer


But wait, it gets worse.

Here is the relevant source code: https://github.com/ruby/ruby/blob/trunk/eval.c#L507-593