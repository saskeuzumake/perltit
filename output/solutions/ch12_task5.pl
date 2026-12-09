#!/usr/bin/env perl
# Глава 12. Решение задачи 12.5: композиция вместо наследования
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

package Logger;
sub new { bless {}, shift }
sub log {
    my ($self, $msg) = @_;
    print scalar(localtime), " $msg\n";
}

package Service;
sub new {
    my ($class, %args) = @_;
    return bless { logger => $args{logger} // Logger->new }, $class;
}
sub run {
    my $self = shift;
    $self->{logger}->log("Сервис запущен");
    return 1;
}

package main;
my $s = Service->new;
$s->run;
