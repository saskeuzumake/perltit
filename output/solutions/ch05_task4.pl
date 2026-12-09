#!/usr/bin/env perl
# Глава 5. Решение задачи 5.4: изменение массива по ссылке
use strict;
use warnings;

sub double_all {
    my ($ref) = @_;
    for my $x (@$ref) {
        $x *= 2;
    }
}

my @a = (1, 2, 3);
double_all(\@a);
print "@a\n";   # 2 4 6
