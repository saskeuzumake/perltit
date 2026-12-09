#!/usr/bin/env perl
# Глава 12. Пример 4: деструктор и область видимости
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

package Resource;
sub new {
    my ($class, $name) = @_;
    print "Открыт ресурс: $name\n";
    return bless { name => $name }, $class;
}
sub DESTROY {
    my $self = shift;
    print "Закрыт ресурс: $self->{name}\n";
}

package main;

{
    my $r = Resource->new("temp.txt");
    print "Работаем с ", $r->{name}, "\n";
}
print "Блок закончился\n";
