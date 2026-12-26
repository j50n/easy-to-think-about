# Five slow lines

This one isn't about reading, but it came out of the same cleanup, and it
has the same moral: look before you rearrange.

A full test build of the engine took 275 seconds. The usual advice is to
split a big module into smaller ones, and we wondered if we should.

Timing the build first changed the question. The engine was under half of
the wait. Everything that uses the engine has to be built again whenever
the engine changes, so splitting it promised little.

So we asked the compiler which expressions had taken it longest to work
out. Five of them, in 37,000 lines, were costing about 30 seconds between
them. The engine's worst was a list like this:

```swift
out.append(contentsOf: [Double(walkers.count), Double(walkerSize),
                        Double(parked.count), Double(parkedSize),
                        /* ...eight more like these */ ])
```

There are many ways to read `Double(...)`, and the compiler was weighing
them all against each other. Stating a type, or writing a plain loop, cut
each of the five to a fraction of a second.

The build now takes 230 seconds, and nothing about the code's arrangement
has changed. In Swift, this finds the lines:

```sh
swiftc -typecheck -Xfrontend -debug-time-expression-type-checking \
  $(find Sources/YourModule -name '*.swift') 2>&1 | sort -rn | head
```
