#!/usr/bin/env perl
# Глава 6. Пример 4: копия против псевдонима
use strict;
use warnings;

my $a = [1, 2, 3];
my $b = $a;             # тот же массив
my $c = [@$a];          # копия

$b->[0] = 99;
print "@$a\n";          # 99 2 3
print "@$c\n";          # 1 2 3

print "ref(a) = ", ref($a), "\n";   # ARRAY
