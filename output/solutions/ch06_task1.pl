#!/usr/bin/env perl
# Глава 6. Решение задачи 6.1: сумма матрицы
use strict;
use warnings;

my @m = (
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9],
);
my $total = 0;
for my $row (@m) {
    my $sum = 0;
    $sum += $_ for @$row;
    print "Строка: $sum\n";
    $total += $sum;
}
print "Всего: $total\n";   # 45
