# Expressing Logical Relations in YAML

When designing YES, YAML Easy Schema, it became clear that the specification would have to support logical relationships. Now, that seems a rather tricky thing to try to express in YAML. And my first thought was that I'd have to resort to some level of string parsing, which did not sit well with me. I wanted the whole spec to be YAML all the way down.

Eventually I realized that it was in fact possible. The trick was to use special logical types: `!and` and `!or`. Then it is easy enough to create logical graphs.

```yaml
example: !and
  - this
  - that
  - !or
    - these
    - those
```

In addition we can add a `!not` type.

```yaml
example: !and
  - this
  - !not that
```

And that about wraps it up. 

Has anyone else come across a need for this sort of thing? Any ideas for improvements? Any caveats I overlooked?
