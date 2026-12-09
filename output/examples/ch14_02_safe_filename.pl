#!/usr/bin/env perl
# Глава 14. Пример 2: безопасное имя файла
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

sub safe_name {
    my ($name) = @_;
    die "Пустое имя\n" unless defined $name && length $name;
    die "Недопустимое имя: $name\n"
        unless $name =~ /^([A-Za-z0-9._-]+)$/;
    my $clean = $1;
    die "Путь запрещён\n" if $clean =~ /\.\./;
    return $clean;
}

for my $n ("report.txt", "../etc/passwd", "a/b", "данные.csv") {
    my $ok = eval { safe_name($n) };
    if ($ok) {
        print "OK: $ok\n";
    } else {
        print "Отказ: $@";
    }
}
