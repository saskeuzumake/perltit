#!/usr/bin/env perl
# Глава 10. Пример 2: окружение и платформа
use strict;
use warnings;

printf "ОС: %s\n", $^O;
printf "Perl: %s (%s)\n", $^V, $];
printf "PID: %d\n", $$;
printf "Старт: %s", scalar localtime $^T;

for my $key (sort qw(HOME PATH TEMP USERNAME)) {
    my $val = $ENV{$key} // "(не задано)";
    print "$key = $val\n";
}
