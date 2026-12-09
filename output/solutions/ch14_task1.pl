#!/usr/bin/env perl
# Глава 14. Решение задачи 14.1: белый список имён
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

sub safe_basename {
    my ($name) = @_;
    die "Имя не задано\n" unless defined $name && length $name;
    die "Недопустимое имя: $name\n"
        unless $name =~ /^([A-Za-z0-9._-]+)$/;
    my $clean = $1;
    die "Путь запрещён\n" if $clean =~ /\.\./;
    return $clean;
}

print safe_basename("report-2024.txt"), "\n";
eval { safe_basename("../etc/passwd") };
print "Отказ: $@" if $@;
