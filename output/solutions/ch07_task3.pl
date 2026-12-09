#!/usr/bin/env perl
# Глава 7. Решение задачи 7.3: транспонирование матрицы
use strict;
use warnings;

my @m = (
    [1, 2, 3],
    [4, 5, 6],
);

my $cols = @{ $m[0] };
my @t;
for my $j (0 .. $cols - 1) {
    for my $i (0 .. $#m) {
        $t[$j][$i] = $m[$i][$j];
    }
}

for my $row (@t) {
    print join(" ", @$row), "\n";
}
