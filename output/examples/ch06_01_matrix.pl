#!/usr/bin/env perl
# Глава 6. Пример 1: двумерный массив
use strict;
use warnings;

my @matrix = (
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9],
);

for my $row (@matrix) {
    print join(" ", @$row), "\n";
}

print "Элемент [1][2] = $matrix[1][2]\n";   # 6
