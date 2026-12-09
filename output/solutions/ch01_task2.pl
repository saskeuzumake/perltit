#!/usr/bin/env perl
# Глава 1. Решение задачи 1.2: сумма массива
use strict;
use warnings;

my @nums = (3, 8, 15, 4);
my $sum = 0;
$sum += $_ for @nums;
print "Сумма: $sum\n";
