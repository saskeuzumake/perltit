#!/usr/bin/env perl
# Глава 12. Пример 2: наследование и SUPER
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

package Animal;
sub new {
    my ($class, %args) = @_;
    return bless { name => $args{name} // "безымянный" }, $class;
}
sub name { my $self = shift; return $self->{name} }
sub speak { my $self = shift; return $self->name . " издаёт звук" }

package Dog;
use parent 'Animal';
sub speak {
    my $self = shift;
    return $self->SUPER::speak() . ": гав!";
}

package main;

my $d = Dog->new(name => "Шарик");
print $d->speak, "\n";          # Шарик издаёт звук: гав!
print "Это Animal? ", ($d->isa("Animal") ? "да" : "нет"), "\n";
