#!/usr/bin/env perl
# Глава 5. Пример 1: функция с аргументами через @_
use strict;
use warnings;

sub max {
    my $max = shift @_;
    for my $x (@_) {
        $max = $x if $x > $max;
    }
    return $max;
}

print max(3, 8, 2, 15, 4), "\n";   # 15
