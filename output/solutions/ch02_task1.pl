#!/usr/bin/env perl
# Решение задачи 2.1
use strict;
use warnings;

my @numbers = (1, 2, 3, 4, 5, 6);
my @even = grep { $_ % 2 == 0 } @numbers;
print "@even\n";
