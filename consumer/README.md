# Separate source consumer

This module declares a versioned Vexstride dependency and uses only the public facade. Its workspace resolves that dependency to this checkout, allowing development before publication:

```sh
moon -C consumer check --deny-warn
moon -C consumer run . --deny-warn
```

It is a source-consumer check, not evidence of a registry release. After publication, verify the same consumer outside any enclosing workspace with a Mooncakes-resolved dependency.

## Try the registry dependency after publication

Copy `moon.mod`, `moon.pkg` and `main.mbt` from this directory into a new directory outside the checkout. These three files declare the `Lyhdsba/vexstride@0.1.0` dependency and exercise it without workspace overrides.

In that directory, run:

```sh
moon update
moon check --deny-warn
moon run . --deny-warn
```

The example screens a price × quantity model, serializes its outputs to CSV, reads them back and checks both effects are positive. On success it prints `Separate consumer: price/quantity model screened through the public API.`
