# What Concerns?

David Heinemeier Hansson, the well known creator of Rails, recently gave a little [pep-talk](http://37signals.com/svn/posts/3372-put-chubby-models-on-a-diet-with-concerns) for the use of `ActiveSupport::Concerns`, making an argument that they were sufficient to satisfy the practical needs of [DCI](http://en.wikipedia.org/wiki/Data,_context_and_interaction)'s theory.

What he fails to explain is what Concerns *really are*. Truth be told, Concerns are essentially a polishing of Ruby's `Module` class to more fully support *multiple inheritance*. Whether out of indifference, simple oversight or perhaps a bit of decorum to save Matz's sensitivities, who has a well known distaste for multiple inheritance, DHH never mentions this simple fact. Concerns are effectively a way for Rails code to include Modules with the same degree of functionality as gained from inheriting a superclass.

To say that Concerns are like DCI Roles, is like saying C structs are like OOP Objects. Yea, there's a similarity there, but it's vastly missing the point.
