#!/usr/bin/env perl
# Глава 3. Пример 2: хеш и срез
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my %capital = (
    Россия  => "Москва",
    Франция => "Париж",
    Япония  => "Токио",
);

# Срез хеша: выбираем несколько значений сразу
my @cities = @capital{"Россия", "Япония"};
print "Города: @cities\n";

# Перебор ключей в алфавитном порядке
for my $country (sort keys %capital) {
    printf "%-10s -> %s\n", $country, $capital{$country};
}
