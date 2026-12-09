#!/usr/bin/env perl
# Глава 13. Решение задачи 13.2: числа или строки
use strict;
use warnings;

sub compare {
    my ($a, $b) = @_;
    my $num = $a == $b ? "равны" : "не равны";
    my $str = $a eq $b ? "равны" : "не равны";
    print "числа: $num; строки: $str\n";
}

compare("10", "10.0");   # числа: равны; строки: не равны
compare("10", "10");     # числа: равны; строки: равны
