#!/usr/bin/env perl
# Глава 8. Пример 1: валидация форматов
use strict;
use warnings;

my @emails = ("user@example.com", "bad@@example", "a.b+c@sub.domain.org");
for my $e (@emails) {
    if ($e =~ /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\z/) {
        print "OK:   $e\n";
    } else {
        print "FAIL: $e\n";
    }
}

my @dates = ("2024-03-15", "2024-3-5", "15.03.2024");
for my $d (@dates) {
    print "$d -> ", ($d =~ /^(\d{4})-(\d{2})-(\d{2})\z/ ? "ISO" : "not ISO"), "\n";
}
