#!/usr/bin/env perl
# Глава 5. Решение задачи 5.1: сумма и среднее
use strict;
use warnings;

sub stats {
    return (0, 0) unless @_;
    my $sum = 0;
    $sum += $_ for @_;
    my $avg = $sum / @_;
    return wantarray ? ($sum, $avg) : $sum;
}

my ($s, $a) = stats(2, 4, 6);
print "sum=$s avg=$a\n";       # sum=12 avg=4
print "scalar: ", scalar stats(1, 2, 3), "\n";   # 6
