#!/usr/bin/env perl
# Глава 14. Решение задачи 14.3: отмывание числа
use strict;
use warnings;

sub untaint_int {
    my ($value, $min, $max) = @_;
    die "Значение не задано\n" unless defined $value;
    $value =~ /^(-?\d+)$/ or die "Не целое число: $value\n";
    my $n = $1;
    die "Вне диапазона: $n\n" if $n < $min || $n > $max;
    return $n;
}

print untaint_int("42", 0, 100), "\n";
eval { untaint_int("200", 0, 100) };
print "Отказ: $@" if $@;
