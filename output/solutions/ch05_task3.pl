#!/usr/bin/env perl
# Глава 5. Решение задачи 5.3: замыкание-умножитель
use strict;
use warnings;

sub make_multiplier {
    my ($k) = @_;
    return sub { return $_[0] * $k };
}

my $double  = make_multiplier(2);
my $tenfold = make_multiplier(10);
print $double->(21), " ", $tenfold->(21), "\n";   # 42 210
