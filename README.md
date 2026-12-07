# ISBN-13 check digit (Ruby)

Completes a 12-digit string using the ISBN-13 check-digit algorithm.
Requires Ruby (version 4.0.10 is selected by `.ruby-version`),
Bundler, and RSpec.

## Setup and specs

From this directory, with rbenv initialized in your shell:

```sh
rbenv install -s "$(cat .ruby-version)"
gem install bundler
bundle install
bundle exec rspec
```

## Usage

```ruby
require_relative "lib/isbn13"

isbn = ISBN13.new
isbn.complete("978014300723") # => "9780143007234"
isbn.complete("978030640614") # => "9780306406140"
```

`complete(input)` validates each input. Validation, the weighted sum, and
check-digit calculation are kept in small private methods. Instances retain no
input state and can be reused for different inputs.

Or run directly from this directory:

```sh
bundle exec ruby -Ilib -risbn13 -e 'puts ISBN13.new.complete(ARGV.fetch(0))' 978014300723
```

`ISBN13#complete` accepts only a string of exactly 12 ASCII digits and
returns a new 13-digit string without modifying the input.
Leading zeros are preserved.
Other types, whitespace, separators, non-ASCII digits, and incorrect lengths
raise `ArgumentError`; input is not silently stripped or converted.

## Algorithm and worked example

1. Multiply each digit from left to right alternately by 1 and 3.
2. Sum the products.
3. Take the sum modulo 10.
4. Subtract the remainder from 10; if the result is 10, use 0.
5. Append the check digit to the original 12-digit string.

For `978014300723`:

```text
(9 x 1) + (7 x 3) + (8 x 1) + (0 x 3) + (1 x 1) + (4 x 3)
+ (3 x 1) + (0 x 3) + (0 x 1) + (7 x 3) + (2 x 1) + (3 x 3)
= 86
86 mod 10 = 6
10 - 6 = 4
Complete ISBN: 9780143007234
```

This is a check-digit calculator only: it does not validate ISBN prefixes,
registration groups, or whether an ISBN has been assigned.

The RSpec suite covers known results, a zero check digit, leading zeros,
input immutability, and invalid input.
