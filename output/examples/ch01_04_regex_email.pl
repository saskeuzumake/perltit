#!/usr/bin/env perl
# Глава 1. Пример 4: регулярное выражение - разбор e-mail
use strict;
use warnings;

my $email = "ivan.petrov\@example.com";
if ($email =~ /([^@]+)@(.+)/) {
    print "Пользователь: $1\n";
    print "Домен:       $2\n";
} else {
    print "Это не похоже на e-mail\n";
}
