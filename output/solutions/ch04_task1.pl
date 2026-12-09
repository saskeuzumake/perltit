#!/usr/bin/env perl
# Глава 4. Решение задачи 4.1: калькулятор скидки
use strict;
use warnings;

my $price = 1999.99;
my $discount = 25;
my $total = $price * (1 - $discount / 100);

printf "Итого: %.2f\n", $total;
print "Большая скидка!\n" if $discount > 50;
