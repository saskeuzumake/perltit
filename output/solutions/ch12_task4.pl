#!/usr/bin/env perl
# Глава 12. Решение задачи 12.4: can и безопасный вызов
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

sub call_if_can {
    my ($obj, $method, @args) = @_;
    my $code = $obj->can($method) or return undef;
    return $obj->$code(@args);
}

package Greeter;
sub new { bless {}, shift }
sub hello { my ($s, $name) = @_; return "Привет, $name" }

package main;
my $g = Greeter->new;
print call_if_can($g, "hello", "Мир"), "\n";
print defined call_if_can($g, "bye") ? "есть" : "метода нет", "\n";
