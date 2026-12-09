#!/usr/bin/env perl
# Глава 4. Решение задачи 4.2: FizzBuzz через тернарный оператор
use strict;
use warnings;

for my $i (1 .. 20) {
    my $out = $i % 15 == 0 ? "FizzBuzz"
            : $i % 3  == 0 ? "Fizz"
            : $i % 5  == 0 ? "Buzz"
            : $i;
    print "$out\n";
}
