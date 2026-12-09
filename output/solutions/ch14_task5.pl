#!/usr/bin/env perl
# Глава 14. Решение задачи 14.5: найти ошибку отладчиком
use strict;
use warnings;

my @nums;
while (my $line = <DATA>) {
    chomp $line;
    push @nums, grep { /^-?\d+$/ } split /\s+/, $line;
}

if (!@nums) {
    print "Нет чисел\n";
} else {
    my $sum = 0;
    $sum += $_ for @nums;
    print "Сумма: $sum\n";
}

__DATA__
10 20 30
abc 40
-5
