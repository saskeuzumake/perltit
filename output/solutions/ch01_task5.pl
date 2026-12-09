#!/usr/bin/env perl
# Глава 1. Решение задачи 1.5: проверка e-mail
use strict;
use warnings;

my $s = "user\@example.com";
if ($s =~ /\@.+\..+/) {
    print "Похоже на e-mail\n";
} else {
    print "Не e-mail\n";
}
