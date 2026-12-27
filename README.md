# Easy to Think About

A short book on what a measured cleanup taught us about code that AI
agents, and people, can change with confidence. It has a set of rules to
paste into your own agents' instructions, the evidence behind each, and
how to run the same trial on your own code.

**To read it,** go to [the website](https://j50n.github.io/easy-to-think-about/),
or start here with [the introduction](src/introduction.md) or
[the rules](src/rules.txt).

**If you're an agent,** read [the book on one page](docs/agents.txt), or
[the whole of it](docs/llms-full.txt). (In `src/` some pages take in others
as they're built, so they're incomplete there.)

**To change it,** edit `src/` and run `./build.sh`, which writes the site
to `docs/` for GitHub Pages. It needs [mdBook](https://rust-lang.github.io/mdBook/) 0.5.
`mdbook serve` shows the pages as you edit.

## Use it for anything

The whole book is free for any use, at work or not: copy it, change it,
paste the rules into your own instructions, sell it. Nobody has to ask, or
say where it came from. It's in the public domain, under
[CC0](LICENSE).

The website in `docs/` also carries mdBook's own scripts and styles, and its
fonts, which keep their own licences.
