#!/usr/bin/env perl
# Глава 4. Пример 2: диапазоны и срезы
use strict;
use warnings;

my @letters = ("a" .. "e");
print "Буквы: @letters\n";

my @slice = @letters[1 .. 3];
print "Срез: @slice\n";

for my $n (1 .. 5) {
    print $n * $n, " ";
}
print "\n";
