Perhaps it's just me. Perhaps I am the only one that has trouble following all those damn parentheses in Lisp code. It doesn't take much, honestly. Three of four levels down and in I start to get dizzy. Here's an example I was just looking at this morning for [Racket Quick Introduction](http://docs.racket-lang.org/quick/).

```racket
(define (checker p1 p2)
  (let ([p12 (hc-append p1 p2)]
        [p21 (hc-append p2 p1)])
    (vc-append p12 p21)))
```

Now, assuming that others do in fact have the same difficulty has it not occurred the creators of syntax highlighting for Lisp, that maybe it would be a good idea to color coordinate the parentheticals?

![Lisp the Rainbow](media/lisp-highlight.png)

Oh, yea. Taste that Rainbow!