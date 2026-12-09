#!/usr/bin/env perl
# Глава 12. Решение задачи 12.2: наследование «Фигура»
use strict;
use warnings;

package Shape;
sub new { my ($c, %a) = @_; bless { %a }, $c }
sub area { return 0 }

package Rect;
use parent 'Shape';
sub area { my $s = shift; return $s->{w} * $s->{h} }

package Circle;
use parent 'Shape';
sub area { my $s = shift; return 3.14159 * $s->{r} ** 2 }

package main;
my @shapes = (
    Rect->new(w => 3, h => 4),
    Circle->new(r => 2),
);
printf "%s: %.2f\n", ref($_), $_->area for @shapes;
