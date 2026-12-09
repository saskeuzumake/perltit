#!/usr/bin/env perl
# Глава 12. Пример 1: класс с конструктором и аксессорами
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

package Point;

sub new {
    my ($class, %args) = @_;
    my $self = bless {
        x => $args{x} // 0,
        y => $args{y} // 0,
    }, $class;
    return $self;
}

sub x {
    my $self = shift;
    $self->{x} = shift if @_;
    return $self->{x};
}
sub y {
    my $self = shift;
    $self->{y} = shift if @_;
    return $self->{y};
}

sub to_string {
    my $self = shift;
    return "(" . $self->x . ", " . $self->y . ")";
}

package main;

my $p = Point->new(x => 3, y => 4);
print $p->to_string, "\n";     # (3, 4)
$p->x(10);
print $p->to_string, "\n";     # (10, 4)
