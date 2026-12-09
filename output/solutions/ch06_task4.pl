#!/usr/bin/env perl
# Глава 6. Решение задачи 6.4: глубокая копия
use strict;
use warnings;

my @orig = ([1, 2], [3, 4]);
my @copy = map { [@$_] } @orig;

$copy[0][0] = 99;
print "orig: $orig[0][0]\n";   # 1
print "copy: $copy[0][0]\n";   # 99
