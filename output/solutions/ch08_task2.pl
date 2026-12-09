#!/usr/bin/env perl
# Глава 8. Решение задачи 8.2: проверка телефона
use strict;
use warnings;

my @phones = ("+7-900-123-45-67", "89001234567", "+7-900-1234567");
for my $p (@phones) {
    my $ok = $p =~ /\A(?:\+7-\d{3}-\d{3}-\d{2}-\d{2}|8\d{10})\z/;
    print "$p: ", ($ok ? "OK" : "BAD"), "\n";
}
