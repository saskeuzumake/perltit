#!/usr/bin/env perl
# Глава 12. Решение задачи 12.3: аксессоры с проверкой
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

package Person;
sub new {
    my ($class, %args) = @_;
    my $self = bless { name => $args{name} // "", age => 0 }, $class;
    $self->age($args{age}) if exists $args{age};
    return $self;
}
sub name {
    my $s = shift;
    $s->{name} = shift if @_;
    return $s->{name};
}
sub age {
    my $s = shift;
    if (@_) {
        my $v = shift;
        die "Возраст должен быть целым от 0 до 150\n"
            unless defined $v && $v =~ /^\d+$/ && $v <= 150;
        $s->{age} = $v;
    }
    return $s->{age};
}

package main;
my $p = Person->new(name => "Анна", age => 30);
print $p->name, ": ", $p->age, "\n";
eval { $p->age(200) };
print "Ошибка: $@" if $@;
