#!/usr/bin/env perl
# Глава 3. Решение задачи 3.1: статистика массива
use strict;
use warnings;

my @data = (4, 8, 15, 16, 23, 42);
my $sum = 0;
$sum += $_ for @data;

print "Длина: ", scalar(@data), "\n";
print "Первый: $data[0]\n";
print "Последний: $data[-1]\n";
print "Сумма: $sum\n";
